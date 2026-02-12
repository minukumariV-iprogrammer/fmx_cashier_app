// lib/core/error/exceptions.dart

/// Base class for all custom exceptions in the application.
abstract class AppException implements Exception {
  final String? _message;
  final String? _prefix;

  AppException([this._message, this._prefix]);

  @override
  String toString() => "$_prefix$_message";
}

/// Exception thrown when there is an issue with the server communication.
class ServerException implements Exception {
  final String message;
  final int? statusCode;
  ServerException({required this.message, this.statusCode});
}

/// Exception thrown when data is not found on the server or locally.
class NotFoundException extends AppException {
  NotFoundException([String? message]) : super(message, "Not Found: ");
}

/// Exception thrown when there is an issue with the local cache.
class CacheException extends AppException {
  CacheException([String? message]) : super(message, "Cache Error: ");
}

/// Exception thrown when there's no data available (e.g., empty list from server).
class NoDataException extends AppException {
  NoDataException([String? message]) : super(message, "No Data: ");
}

/// Exception for network-related issues where connectivity is the problem.
class NetworkException extends AppException {
  NetworkException([String? message]) : super(message, "Network Error: ");
}

/// Exception for input validation errors.
class InputValidationException extends AppException {
  InputValidationException([String? message]) : super(message, "Input Validation Error: ");
}

/// Exception for unauthorized access.
class UnauthorizedException extends AppException {
  UnauthorizedException([String? message]) : super(message, "Unauthorized: ");
}

/// Week Internet
/// retry
///