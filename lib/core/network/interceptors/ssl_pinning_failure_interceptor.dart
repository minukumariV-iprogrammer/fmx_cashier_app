import 'package:dio/dio.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:logger/logger.dart';

import '../../../config/flavor_config.dart';

/// Interceptor to log SSL pinning failures for server-side monitoring.
///
/// This interceptor catches SSL/TLS handshake failures and logs them
/// to Firebase Crashlytics for server-side analysis and alerting.
class SslPinningFailureInterceptor extends Interceptor {
  final Logger _logger;

  SslPinningFailureInterceptor(this._logger);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Check if this is an SSL/TLS related error
    if (_isSslPinningFailure(err)) {
      _logSslPinningFailure(err);
    }

    handler.next(err);
  }

  bool _isSslPinningFailure(DioException err) {
    // Check for various SSL/TLS error indicators
    final errorMessage = err.message?.toLowerCase() ?? '';
    final errorType = err.type;

    return errorType == DioExceptionType.connectionError ||
        errorType == DioExceptionType.badCertificate ||
        errorMessage.contains('certificate') ||
        errorMessage.contains('ssl') ||
        errorMessage.contains('tls') ||
        errorMessage.contains('handshake') ||
        errorMessage.contains('pinning') ||
        err.error?.toString().toLowerCase().contains('certificate') == true ||
        err.error?.toString().toLowerCase().contains('ssl') == true;
  }

  void _logSslPinningFailure(DioException err) {
    final host = err.requestOptions.uri.host;
    final path = err.requestOptions.path;
    final method = err.requestOptions.method;

    final failureInfo = {
      'host': host,
      'path': path,
      'method': method,
      'error_type': err.type.toString(),
      'error_message': err.message ?? 'Unknown error',
      'error_details': err.error?.toString() ?? 'No details',
      'flavor': FlavorConfig.instance.flavor.toString(),
      'api_base_url': FlavorConfig.instance.apiBaseUrl,
      'timestamp': DateTime.now().toIso8601String(),
    };

    _logger.e(
      'SSL Pinning Failure Detected: '
      'host=$host, path=$path, error=${err.message}',
    );

    // Log to Firebase Crashlytics for server-side monitoring
    // Use non-fatal error so it doesn't crash the app
    FirebaseCrashlytics.instance.log(
      'SSL Pinning Failure: $host - ${err.message}',
    );

    FirebaseCrashlytics.instance.setCustomKey('ssl_pinning_failure', true);
    FirebaseCrashlytics.instance.setCustomKey('failed_host', host);
    FirebaseCrashlytics.instance.setCustomKey('failed_path', path);
    FirebaseCrashlytics.instance.setCustomKey('failure_timestamp', failureInfo['timestamp']!);

    // Record as non-fatal error for monitoring
    FirebaseCrashlytics.instance.recordError(
      err.error ?? err.message ?? 'SSL Pinning Failure',
      err.stackTrace,
      reason: 'SSL pinning validation failed for $host',
      fatal: false,
      information: [failureInfo],
    );
  }
}

