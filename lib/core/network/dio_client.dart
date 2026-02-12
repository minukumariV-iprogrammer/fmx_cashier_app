import 'dart:async'; // Provides asynchronous support, like Future.
import 'dart:io'; // Provides File, Socket, and other I/O support.

import 'package:dio/dio.dart'; // The core Dio HTTP client library.
import 'package:dio/io.dart'; // Provides IOHttpClientAdapter for Dio.
import 'package:flutter/foundation.dart'; // Provides kDebugMode for checking the build mode.
import 'package:logger/logger.dart'; // A popular logging library for Dart and Flutter.

import '../../config/flavor_config.dart'; // For accessing flavor-specific configurations like API base URL.
import '../di/service_locator.dart'; // For accessing dependencies via service locator.
import 'encryption/encryption_service.dart'; // Service for handling data encryption.
import 'errors/dialog_service.dart'; // Service for displaying dialogs, like for timeouts.
import 'interceptors/auth_interceptor.dart'; // Interceptor for handling authentication tokens.
import 'interceptors/curl_logger_interceptor.dart'; // Interceptor for logging requests as cURL commands.
import 'interceptors/custom_header_interceptor.dart'; // Interceptor for adding custom headers to requests.
import 'interceptors/encryption_interceptor.dart'; // Interceptor for handling request/response encryption.
import 'interceptors/ssl_pinning_failure_interceptor.dart'; // Interceptor for logging SSL pinning failures.
import 'interceptors/timeout_interceptor.dart'; // Interceptor for handling request timeouts.
import 'ssl/ssl_pinning.dart'; // Utility for SSL pinning.
import 'token_service.dart'; // Service for managing authentication tokens.

/// A wrapper class for the Dio HTTP client, configured with common options and interceptors.
///
/// This class simplifies the creation and configuration of a Dio instance
/// for making network requests throughout the application. It sets up:
/// - Base URL from [FlavorConfig].
/// - Connection and receive timeouts.
/// - Default response type to JSON.
/// - A chain of interceptors for various functionalities like logging,
///   authentication, custom headers, and timeout handling.
class DioClient {
  /// The underlying Dio instance.
  late final Dio _dio;

  /// The logger for this class.
  final Logger _logger;

  // Private constructor to force usage of the static `createAsync` method.
  DioClient._(this._dio, this._logger);

  /// Asynchronous factory to initialize Dio and configure SSL pinning.
  ///
  /// This should be called from your dependency injection setup (e.g., GetIt).
  /// It configures the Dio instance with a base URL, timeouts, and a series
  /// of interceptors for handling various aspects of network requests.
  static Future<DioClient> createAsync({
    required Logger logger,
    required String baseUrl,
    required bool isDevelopment,
    required bool isEncryptionEnabled,
  }) async {
    final dio = Dio();

    // Configure basic Dio options.
    dio.options
      ..baseUrl = baseUrl
      ..connectTimeout = const Duration(milliseconds: 20000)
      ..receiveTimeout = const Duration(milliseconds: 20000)
      ..responseType = ResponseType.json;

    // Add interceptors to the Dio instance.
    // The order of interceptors is important as they are processed in sequence.
    dio.interceptors.add(CustomHeaderInterceptor()); // Adds custom headers to every request.
    dio.interceptors.add(AuthInterceptor(sl<TokenService>(), dio)); // Handles authentication tokens.

    // Add encryption interceptor if enabled.
    if (isEncryptionEnabled) {
      dio.interceptors.add(EncryptionInterceptor(
        sl<EncryptionService>(),
        excludedPaths: [
          // Add any paths to be excluded from encryption here.
        ],
        logger: logger,
      ));
    }

    dio.interceptors.add(CurlLoggerInterceptor(printOnSuccess: true)); // Logs requests as cURL commands.
    dio.interceptors.add(TimeoutInterceptor(dio, sl<DialogService>())); // Handles request timeouts.
    // This interceptor should be added before the adapter to catch handshake errors.
    dio.interceptors.add(SslPinningFailureInterceptor(logger)); // Logs SSL pinning failures.

    // Configure the HTTP client adapter with SSL pinning.
    // This is an asynchronous operation that loads the SSL certificates.
    // await _configureHttpClientAdapter(dio, logger, isDevelopment);

    return DioClient._(dio, logger);
  }

  /// The configured Dio instance.
  Dio get dio => _dio;

  /// Configures the [HttpClientAdapter] for Dio with SSL pinning.
  ///
  /// This method sets up the security context with the pinned SSL certificates.
  /// In development mode, it also allows for proxying and accepts bad certificates
  /// to facilitate debugging with tools like Charles or Postman.
  static Future<void> _configureHttpClientAdapter(
      Dio dio, Logger logger, bool isDevelopment) async {
    SecurityContext? pinnedContext;

    try {
      // Load the custom security context for SSL pinning.
      // This helps prevent man-in-the-middle attacks.
      pinnedContext = await SslPinning.getSecurityContext(logger);
    } catch (e) {
      logger.e("Failed to initialize SSL Pinning context: $e");
      // Rethrow to ensure that the application fails to start if the security
      // configuration cannot be loaded.
      rethrow;
    }

    dio.httpClientAdapter = IOHttpClientAdapter(
      // This callback is used to create a new HttpClient for each request.
      createHttpClient: () {
        // Create an HttpClient with the pinned security context.
        final client = HttpClient(context: pinnedContext);

        // In development and debug mode, allow proxying (e.g., Charles, Postman) and bad certificates.
        // This is a security risk and should only be enabled in development builds.
        if (kDebugMode && isDevelopment) {
          logger.w('⚠️ Development Mode: SSL Verification & Proxying Enabled');
          // This allows the HttpClient to accept self-signed or invalid certificates.
          client.badCertificateCallback =
              (X509Certificate cert, String host, int port) => true;
        }

        return client;
      },
    );
  }
}
