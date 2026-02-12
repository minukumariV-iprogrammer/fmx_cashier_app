import 'dart:async';

import 'package:dio/dio.dart';

import '../errors/dialog_service.dart';

/// A Dio interceptor to handle request timeouts and offer a retry mechanism.
///
/// This interceptor catches specific [DioExceptionType]s related to timeouts:
/// - [DioExceptionType.connectionTimeout]
/// - [DioExceptionType.sendTimeout]
/// - [DioExceptionType.receiveTimeout]
///
/// When a timeout occurs, it uses a [DialogService] to show a timeout dialog
/// to the user, providing an option to retry the failed request.
/// It also manages a retry state to prevent multiple concurrent retry dialogs
/// for the same ongoing retry attempt.
class TimeoutInterceptor extends Interceptor {
  /// The Dio instance used for retrying requests.
  final Dio _dio;

  /// Service used to display the timeout dialog to the user.
  final DialogService _dialogService;

  /// Flag to indicate if a retry operation (initiated by the timeout dialog)
  /// is currently in progress. This helps prevent showing multiple dialogs
  /// if other requests also time out while one retry is being attempted.
  bool _isRetrying = false;

  /// Creates a [TimeoutInterceptor].
  ///
  /// Requires a [Dio] instance for retrying requests and a [DialogService]
  /// for displaying the timeout dialog.
  TimeoutInterceptor(this._dio, this._dialogService);

  /// Intercepts errors that occur during HTTP requests.
  ///
  /// This is where the timeout detection and retry logic is implemented.
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Check if the error is one of the timeout types we're interested in.
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      // If a retry is already in progress (e.g., user clicked "Retry" and we're waiting
      // for that new request), and another timeout occurs (possibly for a different
      // request, or even a subsequent timeout for the same if the retry also times out),
      // we don't want to show another dialog. Let the current error propagate.
      if (_isRetrying) {
        return handler.next(
            err); // Pass the error along without showing a new dialog.
      }

      // Mark that a retry process is now being initiated.
      _isRetrying = true;

      // Use a Completer to bridge the asynchronous gap between showing the dialog
      // and the user's action (retry or cancel), and then the actual retry request.
      // The completer will complete with the response of the retried request or an error.
      final completer = Completer<Response>();

      // Show the timeout dialog.
      // The dialog will call one of two callbacks: onRetry or onCancel (implicitly, if dialog is dismissed).
      _dialogService.showTimeoutDialog(
        onRetry: () async {
          try {
            // User chose to retry. Make the request again using the original request options.
            // _dio.fetch is used to re-execute the request with its original settings.
            final response = await _dio.fetch(err.requestOptions);
            completer.complete(
                response); // Complete with the successful response.
          } on DioException catch (e) {
            // If the retried request also results in an error (e.g., another timeout, or a server error),
            // complete the completer with this new error.
            completer.completeError(e);
          }
        },
        // onCancel: () {
        //   // If the user explicitly cancels or dismisses the dialog,
        //   // we need to complete the completer with the original error to ensure the
        //   // main flow doesn't hang.
        //   if (!completer.isCompleted) {
        //      completer.completeError(err); // Complete with the original timeout error.
        //   }
        // }
        // Note: The original code doesn't explicitly handle onCancel by completing the completer.
        // If DialogService doesn't provide an onCancel that completes the completer,
        // the `await completer.future` below might hang if the dialog is dismissed
        // without hitting "Retry". This depends on DialogService's implementation.
        // For robustness, ensure the completer is always completed.
        // If DialogService's `showTimeoutDialog` itself handles this (e.g., by throwing
        // or returning a specific value on dismissal that leads to `completer.completeError(err)`
        // being called eventually), then explicit onCancel handling here might not be needed.
      );

      try {
        // Wait for the user's interaction with the dialog and the subsequent retry attempt.
        final response = await completer.future;
        _isRetrying =
        false; // Reset the retrying flag as the process is complete (success).
        return handler.resolve(
            response); // Resolve the interceptor chain with the successful retry response.
      } on DioException catch (e) {
        // The retry attempt failed (or the dialog was cancelled and completed with an error).
        _isRetrying =
        false; // Reset the retrying flag as the process is complete (failure).
        return handler.next(
            e); // Pass the error (either from retry or original) along.
      }
    } else {
      // If the error is not a timeout type, just pass it along.
      return handler.next(err);
    }
  }
}