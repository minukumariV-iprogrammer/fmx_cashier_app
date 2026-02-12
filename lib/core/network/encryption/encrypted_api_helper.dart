import '../dio_client.dart';
import 'encrypted_request_model.dart';
import 'encrypted_response_model.dart';
import 'encryption_service.dart';

/// Helper class for making encrypted API calls
/// 
/// This class provides convenient methods for making encrypted API calls
/// and handling the encryption/decryption automatically.
class EncryptedApiHelper {
  final DioClient _dioClient;
  final EncryptionService _encryptionService;

  EncryptedApiHelper(this._dioClient, this._encryptionService);

  /// Makes an encrypted POST request
  /// 
  /// [endpoint] - The API endpoint to call
  /// [requestData] - The data to encrypt and send
  /// Returns the decrypted response data
  Future<Map<String, dynamic>> postEncrypted(
    String endpoint,
    Map<String, dynamic> requestData,
  ) async {
    try {
      // Encrypt the request data
      final encryptedRequest = EncryptedRequestModel.fromRequest(
        requestData,
        _encryptionService,
      );

      // Make the API call
      final response = await _dioClient.dio.post(
        endpoint,
        data: encryptedRequest.toJson(),
      );

      // The response should already be decrypted by the interceptor
      // but we can also handle it manually if needed
      if (response.data is Map<String, dynamic>) {
        final responseData = response.data as Map<String, dynamic>;
        
        // Check if it's an encrypted response format
        if (responseData.containsKey('success') && 
            responseData.containsKey('data') && 
            responseData.containsKey('timestamp')) {
          final encryptedResponse = EncryptedResponseModel.fromJson(responseData);
          return encryptedResponse.getDecryptedData(_encryptionService);
        }
        
        // Return as-is if already decrypted
        return responseData;
      }
      
      throw Exception('Invalid response format');
    } catch (e) {
      throw Exception('Failed to make encrypted API call: $e');
    }
  }

  /// Makes an encrypted PUT request
  /// 
  /// [endpoint] - The API endpoint to call
  /// [requestData] - The data to encrypt and send
  /// Returns the decrypted response data
  Future<Map<String, dynamic>> putEncrypted(
    String endpoint,
    Map<String, dynamic> requestData,
  ) async {
    try {
      // Encrypt the request data
      final encryptedRequest = EncryptedRequestModel.fromRequest(
        requestData,
        _encryptionService,
      );

      // Make the API call
      final response = await _dioClient.dio.put(
        endpoint,
        data: encryptedRequest.toJson(),
      );

      // Handle response (similar to postEncrypted)
      if (response.data is Map<String, dynamic>) {
        final responseData = response.data as Map<String, dynamic>;
        
        if (responseData.containsKey('success') && 
            responseData.containsKey('data') && 
            responseData.containsKey('timestamp')) {
          final encryptedResponse = EncryptedResponseModel.fromJson(responseData);
          return encryptedResponse.getDecryptedData(_encryptionService);
        }
        
        return responseData;
      }
      
      throw Exception('Invalid response format');
    } catch (e) {
      throw Exception('Failed to make encrypted API call: $e');
    }
  }

  /// Makes an encrypted PATCH request
  /// 
  /// [endpoint] - The API endpoint to call
  /// [requestData] - The data to encrypt and send
  /// Returns the decrypted response data
  Future<Map<String, dynamic>> patchEncrypted(
    String endpoint,
    Map<String, dynamic> requestData,
  ) async {
    try {
      // Encrypt the request data
      final encryptedRequest = EncryptedRequestModel.fromRequest(
        requestData,
        _encryptionService,
      );

      // Make the API call
      final response = await _dioClient.dio.patch(
        endpoint,
        data: encryptedRequest.toJson(),
      );

      // Handle response (similar to postEncrypted)
      if (response.data is Map<String, dynamic>) {
        final responseData = response.data as Map<String, dynamic>;
        
        if (responseData.containsKey('success') && 
            responseData.containsKey('data') && 
            responseData.containsKey('timestamp')) {
          final encryptedResponse = EncryptedResponseModel.fromJson(responseData);
          return encryptedResponse.getDecryptedData(_encryptionService);
        }
        
        return responseData;
      }
      
      throw Exception('Invalid response format');
    } catch (e) {
      throw Exception('Failed to make encrypted API call: $e');
    }
  }

  /// Utility method to encrypt data manually
  String encryptData(Map<String, dynamic> data) {
    return _encryptionService.encryptJson(data);
  }

  /// Utility method to decrypt data manually
  Map<String, dynamic> decryptData(String encryptedData) {
    return _encryptionService.decryptJson(encryptedData);
  }

  /// Utility method to decrypt a response payload
  Map<String, dynamic> decryptResponsePayload(String payload) {
    return _encryptionService.decryptJson(payload);
  }
}
