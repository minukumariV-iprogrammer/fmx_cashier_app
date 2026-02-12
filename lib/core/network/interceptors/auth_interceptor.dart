import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../features/onboarding/data/models/refresh_token_response_model.dart';
import '../../../features/onboarding/domain/usecase/refresh_token_usecase.dart';
import '../../di/service_locator.dart';
import '../../navigation/app_routers.dart';
import '../api_constants.dart';
import '../token_service.dart';

/// A Dio interceptor for handling authentication.
///
/// This interceptor is responsible for:
/// 1. Adding the access token to outgoing requests (except for specified public paths).
/// 2. Detecting 401 (Unauthorized) errors.
/// 3. Attempting to refresh the access token using a refresh token when a 401 occurs.
/// 4. Retrying the original request with the new token if refresh is successful.
/// 5. Handling concurrent requests during token refresh by queuing them.
/// 6. Logging out the user and redirecting to the login screen if token refresh fails.
class AuthInterceptor extends Interceptor {
  /// Service for managing access and refresh tokens (storing and retrieving).
  final TokenService _tokenService;
  /// The Dio instance used for retrying requests after token refresh.
  final Dio _dio;
  /// Flag to indicate if a token refresh operation is currently in progress.
  /// This helps prevent multiple concurrent refresh attempts.
  bool _isRefreshing = false;
  /// A list of [Completer]s used to queue requests that arrive while a token refresh is in progress.
  /// Each Completer corresponds to a queued request and will be completed (or errored)
  /// when the token refresh operation finishes.
  final List<Completer<void>> _refreshCompleters = [];

  /// List of API paths that do not require an authentication token.
  static const List<String> _noAuthPaths = [
    ApiConstants.sendOtp,
    ApiConstants.checkReferralCode,
    ApiConstants.verifyOtp,
    ApiConstants.resendOtp,
    ApiConstants.refreshToken,
    ApiConstants.getTc,
    ApiConstants.faqList,
    ApiConstants.appVersion,
  ];

  /// Creates an [AuthInterceptor].
  ///
  /// Requires a [TokenService] for token management and a [Dio] instance
  /// for retrying requests.
  AuthInterceptor(this._tokenService, this._dio);

  /// Intercepts outgoing requests *before* they are sent.
  ///
  /// - If a token refresh is already in progress, it queues the current request
  ///   by adding a [Completer] to [_refreshCompleters]. The request will wait
  ///   for the completer to finish before proceeding or failing.
  /// - If the request path is a public path (in [_noAuthPaths]), it skips token addition.
  /// - Otherwise, it retrieves the access token from [_tokenService] and adds it
  ///   to the 'Authorization' header.
  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    // If a refresh is in progress and this is not the refresh token request itself,
    // queue this request until the refresh is done.
    if (_isRefreshing && options.path != ApiConstants.refreshToken) {
      if (kDebugMode) {
        print("AuthInterceptor: Refresh in progress. Queuing request to ${options.path}");
      }
      final completer = Completer<void>();
      _refreshCompleters.add(completer);
      try {
        await completer.future; // Wait for the refresh to complete or fail.
      } catch (e) {
        // The token refresh failed while this request was waiting.
        // We create a new DioException to reject the handler,
        // so this request fails cleanly instead of attempting to proceed without a valid token.
        if (kDebugMode) {
          print("AuthInterceptor: Queued request to ${options.path} is failing because token refresh failed.");
        }
        final error = DioException(
          requestOptions: options,
          message: "Token refresh failed, cancelling subsequent request.",
          error: e, // Propagate the original refresh error.
        );
        return handler.reject(error);
      }
    }

    // Don't add an authentication token for paths that are explicitly marked as not requiring auth.
    if (_noAuthPaths.any((path) => options.path.endsWith(path))) {
      if (kDebugMode) {
        print("AuthInterceptor: No auth token needed for ${options.path}");
      }
      return handler.next(options); // Proceed without adding a token.
    }

    // For protected paths, add the access token to the request header.
    final accessToken = await _tokenService.getAccessToken();
    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
      if (kDebugMode) {
        print("AuthInterceptor: Token added for ${options.path}");
      }
    } else {
      // This case might occur if the user was logged out or tokens were cleared,
      // but a request to a protected route is still attempted.
      // The request will likely fail with a 401, which will then be handled by the onError logic.
      if (kDebugMode) {
        print("AuthInterceptor: No access token found for protected route ${options.path}. This might lead to 401.");
      }
    }
    return handler.next(options); // Proceed with the modified request.
  }

  /// Intercepts errors that occur during HTTP requests.
  ///
  /// - Specifically handles 401 (Unauthorized) errors on protected paths.
  /// - If a 401 occurs and no refresh is in progress, it initiates the token refresh flow.
  ///   - Sets `_isRefreshing` to true.
  ///   - Calls `_performTokenRefresh()` to get new tokens.
  ///   - If refresh is successful:
  ///     - Notifies all queued requests (via `_notifyRefreshCompleters`) to proceed.
  ///     - Updates the original request's header with the new token.
  ///     - Retries the original request using `_dio.fetch()`.
  ///   - If refresh fails:
  ///     - Notifies queued requests that the refresh failed.
  ///     - Calls `_handleLogoutAndReject()` to log out the user.
  /// - If a 401 occurs while a refresh is already in progress, it queues the current
  ///   request (similar to `onRequest`) and waits for the ongoing refresh to complete.
  ///   Then, it retries the request with the new token if the refresh was successful.
  /// - For non-401 errors, or 401s on public paths, it simply passes the error along.
  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final isProtectedPath = !_noAuthPaths.any((path) => err.requestOptions.path.endsWith(path));

    // We only care about 401 errors on paths that are supposed to be protected.
    if (err.response?.statusCode == 401 && isProtectedPath) {
      if (kDebugMode) {
        print("AuthInterceptor: Received 401 for ${err.requestOptions.path}.");
      }

      if (!_isRefreshing) {
        // This is the first request to fail with 401 since the last successful refresh,
        // or the first 401 ever, so it triggers the refresh mechanism.
        if (kDebugMode) {
          print("AuthInterceptor: Starting token refresh...");
        }
        _isRefreshing = true;

        try {
          final newTokens = await _performTokenRefresh();
          if (newTokens != null) {
            // Token refresh was successful.
            _isRefreshing = false; // Reset the flag before notifying completers.
            if (kDebugMode) {
              print("AuthInterceptor: Token refresh successful. Retrying original request to ${err.requestOptions.path}");
            }
            // Notify all queued requests that they can proceed (the refresh was successful).
            _notifyRefreshCompleters(success: true);

            // Update the original request's header with the new access token.
            err.requestOptions.headers['Authorization'] = 'Bearer ${newTokens.data?.accessToken ?? ""}';

            // Retry the original request using the same Dio instance but with updated headers.
            final response = await _dio.fetch(err.requestOptions);
            return handler.resolve(response); // Resolve with the response from the retried request.
          } else {
            // Token refresh failed (e.g., refresh token was invalid or expired).
            // _performTokenRefresh itself handles logging this specific failure.
            throw Exception("Failed to refresh token, logging out."); // This will be caught by the catch block below.
          }
        } catch (e) {
          // Any error during the refresh process (network issue during refresh, parsing error, or the explicit throw above).
          if (kDebugMode) {
            print("AuthInterceptor: Token refresh failed with error: $e. Logging out.");
          }
          // Notify queued requests that the refresh failed, passing the error.
          _notifyRefreshCompleters(success: false, error: e);
          // Proceed to log out the user and reject the original request's error.
          await _handleLogoutAndReject(err, handler);
        } finally {
          // Ensure _isRefreshing is always reset, even if an unexpected error occurs
          // that bypasses the explicit reset points.
          _isRefreshing = false;
        }
      } else {
        // A token refresh is already in progress, so this request (which also got a 401) needs to wait.
        if (kDebugMode) {
          print("AuthInterceptor: Refresh in progress. Queuing request to ${err.requestOptions.path} after 401.");
        }
        final completer = Completer<void>();
        _refreshCompleters.add(completer);

        try {
          await completer.future; // Wait for the ongoing refresh to complete or fail.

          // The ongoing refresh was successful, so we can now retry *this* request.
          final newAccessToken = await _tokenService.getAccessToken(); // Get the newly refreshed token.
          if (newAccessToken != null) {
            err.requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';
            if (kDebugMode) {
              print("AuthInterceptor: Waited for refresh. Retrying original request to ${err.requestOptions.path}");
            }
            final response = await _dio.fetch(err.requestOptions);
            return handler.resolve(response); // Resolve with the response from the retried request.
          } else {
            // This case is unlikely if the completer succeeded (meaning refresh was successful),
            // but it's a defensive check. It implies the token wasn't stored correctly after refresh.
            throw Exception("Refresh completed, but new token is null after waiting. Cannot retry.");
          }
        } catch (e) {
          // The refresh (that we were waiting for) failed.
          // This request should also fail. We reject its original error.
          if (kDebugMode) {
            print("AuthInterceptor: Waited for refresh, but it failed. Rejecting original request to ${err.requestOptions.path} with its original error: ${err.message}");
          }
          return handler.reject(err); // Reject with the original error of this request.
        }
      }
    } else {
      // For non-401 errors, or 401s on public paths (which shouldn't happen but is a safeguard),
      // just pass them along without special handling.
      return handler.next(err);
    }
  }

  /// Notifies all queued [Completer]s that the token refresh operation has finished.
  ///
  /// - If [success] is true, completes the completers normally.
  /// - If [success] is false, completes the completers with an error.
  /// Clears the list of completers afterwards.
  void _notifyRefreshCompleters({required bool success, Object? error}) {
    for (var completer in _refreshCompleters) {
      if (!completer.isCompleted) {
        if (success) {
          completer.complete();
        } else {
          // If no specific error is provided, use a generic one.
          completer.completeError(error ?? Exception("Token refresh failed."));
        }
      }
    }
    _refreshCompleters.clear(); // Clear the list after processing.
  }

  /// Performs the actual token refresh logic.
  ///
  /// 1. Retrieves the current refresh token from [_tokenService].
  /// 2. If no refresh token is available, returns `null`.
  /// 3. Calls the [RefreshTokenUseCase] to get new tokens from the server.
  /// 4. If the use case is successful:
  ///    - Stores the new access and refresh tokens using [_tokenService].
  ///    - Returns the [RefreshTokenResponseModel].
  /// 5. If the use case fails or an exception occurs, returns `null`.
  Future<RefreshTokenResponseModel?> _performTokenRefresh() async {
    final refreshToken = await _tokenService.getRefreshToken();
    if (refreshToken == null) {
      if (kDebugMode) {
        print("AuthInterceptor: No refresh token available. Cannot refresh.");
      }
      return null; // Cannot proceed without a refresh token.
    }

    try {
      // Obtain the RefreshTokenUseCase from the service locator.
      final refreshTokenUseCase = sl<RefreshTokenUseCase>();
      // Execute the use case with the current refresh token.
      final result = await refreshTokenUseCase(refreshToken);

      // Process the result using Either's fold method.
      return await result.fold(
            (failure) {
          // The refresh token use case returned a failure (e.g., network error, invalid refresh token).
          if (kDebugMode) {
            print("AuthInterceptor: Refresh token use case failed: $failure");
          }
          return null; // Signal that the refresh failed.
        },
            (successResponse) async {
          // The refresh token use case was successful.
          // Store the new tokens.
          await _tokenService.setTokens(
            accessToken: successResponse.data?.accessToken ?? "", // Use new access token.
            // Some APIs might return a new refresh token as well, use it if available.
            // Otherwise, continue using the old one (though this is less common for robust refresh flows).
            refreshToken: successResponse.data?.refreshToken ?? refreshToken,
          );
          if (kDebugMode) {
            print("AuthInterceptor: Tokens refreshed and stored successfully.");
          }
          return successResponse; // Return the successful response model.
        },
      );
    } catch (e) {
      // Catch any unexpected exceptions during the refresh token API call itself.
      if (kDebugMode) {
        print("AuthInterceptor: Unexpected error during token refresh API call: $e");
      }
      return null; // Signal that the refresh failed due to an exception.
    }
  }

  /// Handles the logout process when token refresh fails or is not possible.
  ///
  /// - Clears stored tokens using [_tokenService].
  /// - Navigates the user to the login screen using [AppRouter].
  /// - Rejects the original [DioException] with a message indicating logout.
  Future<void> _handleLogoutAndReject(DioException err, ErrorInterceptorHandler handler) async {
    if (kDebugMode) {
      print("AuthInterceptor: Handling logout due to unrecoverable auth error for ${err.requestOptions.path}.");
    }
    // Clear any stored authentication tokens.
    await _tokenService.clearTokens();

    // Navigate to the login screen.
    // Ensure AppRouter and AppRoutes are configured for global navigation.
    // Consider using a navigator key if this interceptor is used outside widget context.
    AppRouter.router.goNamed(AppRoutes.login);

    // Reject the original error to stop further processing of the request that failed.
    // A new DioException is created to provide a more specific message about the logout.
    return handler.reject(DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
        error: err.error, // Preserve the original error for context if needed.
        message: "User logged out due to authentication failure. Original request to ${err.requestOptions.path} failed."));
  }
}
