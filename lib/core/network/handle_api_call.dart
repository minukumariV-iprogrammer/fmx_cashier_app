import 'package:dio/dio.dart';

import 'errors/exceptions.dart';

Future<T> handleApiCall<T>(Future<T> apiCall) async {
  try {
    // Attempt to execute the provided API call and await its result.
    return await apiCall;
  } on DioException catch (e) {
    // Handle Dio-specific exceptions (e.g., network errors, HTTP status code errors).
    // Construct a ServerException with a message.
    // Prioritize using the 'message' field from the Dio response data if available.
    // Otherwise, use the DioException's message, or a generic fallback message.
    throw ServerException(
        message: e.response
            ?.data?['message'] ?? // Check for a 'message' field in response data
            e.message ?? // Fallback to DioException's message
            'An API error occurred' // Generic fallback
    );
  } catch (e) {
    // Handle any other unexpected exceptions that might occur during the API call.
    // Construct a ServerException with a message that includes the string representation
    // of the caught error.
    throw ServerException(
        message: 'An unexpected error occurred: ${e.toString()}');
  }
}