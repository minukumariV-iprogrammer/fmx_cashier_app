import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

import '../encryption/encrypted_response_model.dart';
import '../encryption/encryption_service.dart';

/// Interceptor that handles encryption/decryption of API requests and responses
/// 
/// This interceptor automatically:
/// 1. Encrypts outgoing request bodies
/// 2. Decrypts incoming response bodies
/// 3. Handles encryption errors gracefully
class EncryptionInterceptor extends Interceptor {
  final EncryptionService _encryptionService;
  final List<String> _excludedPaths;
  final Logger? _logger;

  /// Creates an [EncryptionInterceptor]
  /// 
  /// [encryptionService] - Service to handle encryption/decryption
  /// [excludedPaths] - List of API paths that should not be encrypted
  /// [logger] - Optional logger instance for logging encrypted payloads and decrypted responses
  EncryptionInterceptor(
    this._encryptionService, {
    List<String> excludedPaths = const [],
    Logger? logger,
  }) : _excludedPaths = excludedPaths,
       _logger = logger;

  /// Intercepts outgoing requests to encrypt the request body
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      // Skip encryption for excluded paths
      if (_shouldSkipEncryption(options.path)) {
        return handler.next(options);
      }

      // Only encrypt POST, PUT, PATCH requests with body
      if (_shouldEncryptRequest(options)) {
        // Log original payload before encryption in debug mode
        if (kDebugMode && _logger != null) {
          try {
            final prettyJson = const JsonEncoder.withIndent('  ').convert(options.data);
            _logger.d(
                "--> REQUEST BEFORE ENCRYPTION [${options.method}] ${options.uri}\n"
                    "Original Payload:\n$prettyJson"
            );
          } catch (e) {
            _logger.d(
                "--> REQUEST BEFORE ENCRYPTION [${options.method}] ${options.uri}\n"
                    "Original Payload: ${options.data.toString()}"
            );
          }
        }

        final encryptedBody = await _encryptRequestBody(options.data);
        options.data = encryptedBody;

        // Update content type
        options.headers['Content-Type'] = 'application/json';
      }

      handler.next(options);
    } catch (e) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: 'Failed to encrypt request: $e',
        ),
      );
    }
  }

  /// Intercepts incoming responses to decrypt the response body
  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    try {
      // Skip decryption for excluded paths
      if (_shouldSkipEncryption(response.requestOptions.path)) {
        return handler.next(response);
      }

      // Decrypt response if it contains encrypted data
      if (_shouldDecryptResponse(response)) {
        final decryptedData = await _decryptResponseBody(response.data);
        response.data = decryptedData;
        // Log decrypted response in debug mode
        if (kDebugMode && _logger != null) {
          try {
            final prettyJson = const JsonEncoder.withIndent('  ').convert(decryptedData);
            _logger.d(
                "<-- DECRYPTED RESPONSE ${response.statusCode} [${response.requestOptions.method}] ${response.requestOptions.uri}\n"
                    "Decrypted Response:\n$prettyJson"
            );
          } catch (e) {
            _logger.d(
                "<-- DECRYPTED RESPONSE ${response.statusCode} [${response.requestOptions.method}] ${response.requestOptions.uri}\n"
                    "Decrypted Response: ${decryptedData.toString()}"
            );
          }
        }
      }

      handler.next(response);
    } catch (e) {
      handler.reject(
        DioException(
          requestOptions: response.requestOptions,
          error: 'Failed to decrypt response: $e',
        ),
      );
    }
  }

  /// Determines if encryption should be skipped for the given path
  bool _shouldSkipEncryption(String path) => _excludedPaths.any((excludedPath) => path.contains(excludedPath));

  /// Determines if the request should be encrypted
  bool _shouldEncryptRequest(RequestOptions options) => (options.method == 'POST' ||
            options.method == 'PUT' ||
            options.method == 'PATCH') &&
           options.data != null &&
           options.data is Map<String, dynamic>;

  /// Determines if the response should be decrypted
  bool _shouldDecryptResponse(Response response) => response.data is Map<String, dynamic> &&
           response.data.containsKey('payload') ||
           (response.data.containsKey('data') &&
            response.data.containsKey('success'));

  /// Encrypts the request body
  Future<Map<String, dynamic>> _encryptRequestBody(dynamic requestData) async {
    if (requestData is Map<String, dynamic>) {
      final encryptedPayload = _encryptionService.encryptJson(requestData);
      return {'payload': encryptedPayload};
    } else if (requestData is String) {
      final encryptedPayload = _encryptionService.encrypt(requestData);
      return {'payload': encryptedPayload};
    } else {
      throw EncryptionException('Unsupported request data type: ${requestData.runtimeType}');
    }
  }

  /// Decrypts the response body
  Future<Map<String, dynamic>> _decryptResponseBody(dynamic responseData) async {
    if (responseData is Map<String, dynamic>) {
      // Check if it's a simple encrypted response with just payload
      if (responseData.containsKey('payload') && responseData.length == 1) {
        final decryptedData = _encryptionService.decryptJson(responseData['payload']);
        return decryptedData;
      }

      if (responseData.containsKey('success') && 
          responseData.containsKey('message') && 
          responseData.containsKey('data')) {
        
        final encryptedResponse = EncryptedResponseModel.fromJson(responseData);
        final decryptedData = encryptedResponse.getDecryptedData(_encryptionService);

        // Check if decrypted data has pagination structure (contains data array + pagination fields)
        final hasPaginationStructure = decryptedData.containsKey('data') && 
            decryptedData['data'] is List &&
            (decryptedData.containsKey('page') || 
             decryptedData.containsKey('limit') || 
             decryptedData.containsKey('total'));
        
        if (hasPaginationStructure) {
          // Return pagination structure as-is (data array with pagination fields)
          return {
            'success': encryptedResponse.success,
            'message': encryptedResponse.message,
            'data': decryptedData, // Keep the entire pagination structure
          };
        }
        
        // Handle case where decrypted data contains a list but no pagination
        if (decryptedData.containsKey('data') && decryptedData['data'] is List) {
          return {
            'success': encryptedResponse.success,
            'message': encryptedResponse.message,
            'data': decryptedData['data'],
          };
        }
        
        // Handle case where decrypted data is directly a list (no wrapper)
        if (decryptedData is List) {
          return {
            'success': encryptedResponse.success,
            'message': encryptedResponse.message,
            'data': decryptedData,
          };
        }
        
        // Return the decrypted data as the data field (for simple objects)
        return {
          'success': encryptedResponse.success,
          'message': encryptedResponse.message,
          'data': decryptedData,
        };
      }
    }
    
    // Return as-is if no encryption detected
    return responseData;
  }
}

/// Extension to make it easier to work with encrypted responses
extension EncryptedResponseExtension on Response {
  /// Gets the response as an encrypted response model
  EncryptedResponseModel get asEncryptedResponse {
    if (data is Map<String, dynamic>) {
      return EncryptedResponseModel.fromJson(data as Map<String, dynamic>);
    }
    throw EncryptionException('Response data is not a valid encrypted response format');
  }

  /// Decrypts the response data using the provided encryption service
  Map<String, dynamic> decryptData(EncryptionService encryptionService) => asEncryptedResponse.getDecryptedData(encryptionService);
}
