import 'dart:convert';
import 'dart:developer'; // For logging

import 'package:dio/dio.dart';

/// A Dio Interceptor that logs network requests as cURL commands.
///
/// This interceptor is primarily useful for debugging. It constructs a cURL
/// command representation of each outgoing request, allowing developers to
/// easily replicate the request in a terminal for inspection or testing.
class CurlLoggerInterceptor extends Interceptor {
  /// If `true`, cURL commands will also be printed for successful responses.
  /// If `false` (or `null`), cURL commands will only be printed for errors.
  final bool? printOnSuccess;

  /// If `true` (default), `FormData` will be converted to a `Map` of its fields
  /// for inclusion in the cURL command's data (-d) section. This makes the
  /// cURL command more readable for typical form data. If `false`, `FormData`
  /// might not be represented in a directly usable cURL format if it contains files.
  final bool convertFormData;

  /// Creates a [CurlLoggerInterceptor].
  ///
  /// - [printOnSuccess]: Determines if cURL commands are logged for successful responses.
  /// - [convertFormData]: Specifies if `FormData` should be converted to a map for logging.
  CurlLoggerInterceptor({this.printOnSuccess, this.convertFormData = true});

  /// Called when an error occurs during a request.
  ///
  /// This method will always log the cURL representation of the request that failed.
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _renderCurlRepresentation(
        err.requestOptions); // Log the cURL command for the failed request.
    return handler.next(
        err); // Pass the error to the next interceptor or to the app.
  }

  /// Called when a response is received successfully.
  ///
  /// This method will log the cURL representation of the request if [printOnSuccess] is `true`.
  @override
  void onResponse(Response response,
      ResponseInterceptorHandler handler,) {
    // Only print on success if explicitly configured to do so.
    if (printOnSuccess == true) { // Explicitly check for true
      _renderCurlRepresentation(response.requestOptions);
    }
    return handler.next(
        response); // Pass the response to the next interceptor or to the app.
  }

  /// Logs the cURL representation of the given [requestOptions].
  ///
  /// This method attempts to generate and log the cURL command. It includes a
  /// try-catch block to prevent errors during cURL generation from crashing the app.
  void _renderCurlRepresentation(RequestOptions requestOptions) {
    try {
      // Use the 'developer.log' function for potentially long cURL strings.
      // It handles large outputs better than 'print' in some environments.
      log(_cURLRepresentation(requestOptions));
    } catch (err) {
      log(
          'CurlLoggerInterceptor: Unable to create a CURL representation of the requestOptions. Error: $err');
    }
  }

  /// Constructs a cURL command string from the given [RequestOptions].
  ///
  /// This method meticulously builds the cURL command by processing the method,
  /// headers, data, and URI from the [options].
  String _cURLRepresentation(RequestOptions options) {
    // Start with the basic cURL command and -i to include headers in the output.
    final components = <String>['curl -i'];

    // Add the HTTP method using -X if it's not GET (which is the default for cURL).
    if (options.method.toUpperCase() != 'GET') {
      components.add('-X ${options.method}');
    }

    // Add request headers.
    // Iterates through all headers and adds them in the "-H 'Header-Name: Header-Value'" format.
    // Cookies are often handled specially by cURL or can be very long, so they are excluded here by default.
    options.headers.forEach((k, v) {
      if (k != 'Cookie') { // Exclude cookies from the generic header list.
        components.add('-H "$k: $v"');
      }
    });

    // Add request data (body).
    if (options.data != null) {
      // If the data is FormData and convertFormData is true, transform it.
      // This is because FormData objects (especially with files) cannot be directly JSON-serialized
      // in a way that's useful for a simple cURL -d parameter.
      // Converting to a map of fields provides a representation of the textual parts of the form.
      if (options.data is FormData && convertFormData == true) {
        // Create a Map from the FormData fields. This will lose file information.
        options.data = Map.fromEntries((options.data as FormData).fields);
      }

      // JSON encode the data and escape double quotes for safe inclusion in the cURL command.
      // The `replaceAll('"', '\\"')` escapes existing double quotes within the JSON string.
      final data = json.encode(options.data).replaceAll('"', '\\"');
      components.add('-d "$data"');
    }

    // Add the request URI, enclosed in double quotes.
    components.add('"${options.uri.toString()}"');

    // Join all components with ' \' to create a multi-line cURL command for better readability.
    // Each part of the command will be on a new line, indented with a tab.
    return components.join(' \\\n\t');
  }
}