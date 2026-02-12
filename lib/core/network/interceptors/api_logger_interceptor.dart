import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart'; // For kDebugMode to conditionally log.
import 'package:logger/logger.dart'; // For structured logging.

/// A Dio interceptor for logging API requests, responses, and errors.
///
/// This interceptor helps in debugging network interactions by printing
/// relevant information to the console when [kDebugMode] is true.
class ApiLoggingInterceptor extends Interceptor {
  /// The logger instance used to output log messages.
  final Logger logger;

  /// Creates an [ApiLoggingInterceptor].
  ///
  /// Requires a [Logger] instance to handle the actual logging.
  ApiLoggingInterceptor(this.logger);

  /// Intercepts successful HTTP responses.
  ///
  /// Logs the status code, method, URI, and the response data if in debug mode.
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // Only log if the application is running in debug mode.
    if (kDebugMode) {
      logger.i(
          "<-- SUCCESS ${response.statusCode} [${response.requestOptions
              .method}] ${response.requestOptions.uri}\n"
              "Response: ${response.data}"
      );
    }
    // Continue the interceptor chain.
    super.onResponse(response, handler);
  }

  /// Intercepts HTTP errors (DioException).
  ///
  /// Logs detailed error information including status code, method, URI,
  /// error type, message, and response data if in debug mode.
  /// It also specifically logs a warning for 401 errors and attempts to log
  /// raw JSON error data if available.
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Only log if the application is running in debug mode.
    if (kDebugMode) {
      // Log comprehensive error details.
      logger.e(
        "<--   ERROR ${err.response?.statusCode} [${err.requestOptions
            .method}] ${err.requestOptions.uri}\n"
            "Error Type: ${err.type}\n"
            "Message: ${err.message}\n"
            "Response Data: ${err.response?.data}",
        // Log response data associated with the error.
        error: err.error, // The original error object, if any.
        stackTrace: err
            .stackTrace, // The stack trace associated with the error.
      );

      // Special handling for 401 Unauthorized errors.
      // This suggests that authentication issues should ideally be handled by a dedicated AuthInterceptor.
      if (err.response?.statusCode == 401) {
        logger.w(
            "ApiLoggingInterceptor: Caught a 401. This should ideally be handled by an AuthInterceptor.");
      }

      // Attempt to log the raw JSON from the error response if it's a Map.
      // This can be useful for debugging API error structures.
      if (err.response?.data != null &&
          err.response!.data is Map<String, dynamic>) {
        try {
          // Encode the error data map to a JSON string for logging.
          logger.w("Raw API Error JSON: ${json.encode(err.response!.data)}");
        } catch (e) {
          // Catch and log any errors that occur during JSON encoding or logging.
          logger.w("Failed to encode or log raw API error JSON: $e");
        }
      }
    }
    // Continue the interceptor chain to allow other interceptors or the app to handle the error.
    super.onError(err, handler);
  }
}