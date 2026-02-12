import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../constants/shared_preference_keys.dart';
import '../../di/service_locator.dart';
import '../../usecase/delete_all_secure_data_usecase.dart';
import '../../usecase/read_secure_data_usecase.dart';
import '../../usecase/save_secure_data_usecase.dart';
import '../api_constants.dart';

/// A Dio interceptor that adds a custom 'x-tenant-id' header to requests,
/// except for a predefined list of excluded endpoints.
///
/// This interceptor is responsible for:
/// 1. Reading a 'cityId' from secure storage, which is used as the tenant ID.
/// 2. If reading from secure storage fails (e.g., due to a platform exception,
///    which might happen if secure storage is corrupted or unavailable),
///    it attempts to clear all secure data (except for the FCM token) and
///    uses a default tenant ID. This is a recovery mechanism.
/// 3. Adding the 'x-tenant-id' header to the request if the endpoint is not
///    in the exclusion list.
/// 4. Logging request, response, and error details if the application is in debug mode.
class CustomHeaderInterceptor extends Interceptor {
  /// Called when a request is about to be sent.
  ///
  /// This method implements the core logic for adding the 'x-tenant-id' header.
  @override
  void onRequest(RequestOptions options,
      RequestInterceptorHandler handler) async {
    // Define a list of API endpoints that should NOT have the 'x-tenant-id' header.
    // These are typically public endpoints or endpoints that don't operate within a tenant context.
    const excludedEndpoints = <String>[
      ApiConstants.sendOtp,
      ApiConstants.checkReferralCode,
      ApiConstants.verifyOtp,
      ApiConstants.resendOtp,
      ApiConstants.refreshToken,
      ApiConstants.appVersion
    ];

    // Retrieve necessary use cases from the service locator.
    final readData = sl<ReadSecureDataUseCase>();
    final deleteAllData = sl<DeleteAllSecureDataUseCase>();

    String? cityId; // Initialize cityId, which will be used as the tenant ID.

    try {
      // Attempt to read the user's city ID from secure storage.
      // Use current city for most APIs (allows viewing data for different cities)
      // Use default city for spin configuration (should always use user's original city)
      if(options.path.contains("api/spin/configuration") || options.path.contains("/api/spin/claim")){
        cityId = await readData(key: SharedPreferenceKeys.userDefaultCityId);
      }else{
        // Try current city first, fallback to default city
        cityId = await readData(key: SharedPreferenceKeys.currentCityId);
        if (cityId == null || cityId.isEmpty) {
          cityId = await readData(key: SharedPreferenceKeys.userDefaultCityId);
        }
      }
    } on PlatformException catch (e) {
      // Handle cases where reading from secure storage fails.
      // This could indicate corrupted storage or other platform-level issues.
      if (kDebugMode) {
        print(
            'CustomHeaderInterceptor: Could not read secure storage. Clearing all data. Error: $e');
      }
      // As a recovery measure, clear all secure data but try to preserve the FCM token.
      final saveData = sl<SaveSecureDataUseCase>();
      final fcmToken = await readData(key: SharedPreferenceKeys.fcmToken); // Read current FCM token.
      await deleteAllData(); // Clear all secure storage.
      await saveData(key: SharedPreferenceKeys.fcmToken, value: fcmToken ?? ''); // Save FCM token back.
      cityId = null; // Reset cityId as it couldn't be retrieved.
    }

    // Determine if the 'x-tenant-id' header should be added based on the request path.
    // It should be added if the current request's path does NOT start with any of the excluded endpoint paths.
    final shouldAddTenantId = !excludedEndpoints.any((endpoint) =>
        options.path.startsWith(endpoint));

    if (shouldAddTenantId) {
      // Add the 'x-tenant-id' header. Use the retrieved cityId, or a default value if cityId is null.
      // The default value "1000000000000" might be a placeholder or a global tenant ID.
      options.headers['x-tenant-id'] = cityId ?? "1000000000000";
      if (kDebugMode) {
        print('CustomHeaderInterceptor: Added x-tenant-id header: ${options
            .headers['x-tenant-id']} for ${options.path}');
      }
    } else {
      // Log if the header was skipped for an excluded endpoint.
      if (kDebugMode) {
        print(
            'CustomHeaderInterceptor: Skipped adding x-tenant-id header for excluded endpoint: ${options
                .path}');
      }
    }

    // Continue the interceptor chain, allowing the request to proceed (either modified or as is).
    super.onRequest(options, handler);
  }

  /// Called when a response is received successfully.
  ///
  /// Logs basic response information if in debug mode.
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      print('CustomHeaderInterceptor: RESPONSE[${response
          .statusCode}] => PATH: ${response.requestOptions.path}');
    }
    // Continue the interceptor chain.
    super.onResponse(response, handler);
  }

  /// Called when an error occurs during a request.
  ///
  /// Logs basic error information if in debug mode.
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      print('CustomHeaderInterceptor: ERROR[${err.response
          ?.statusCode}] => PATH: ${err.requestOptions.path}');
    }
    // Continue the interceptor chain.
    super.onError(err, handler);
  }
}