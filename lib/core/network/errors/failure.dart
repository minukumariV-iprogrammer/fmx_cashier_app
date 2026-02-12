import 'package:equatable/equatable.dart';

/// Base class for all Failures.
/// Failures are used to represent errors that are expected and handled by the application,
/// typically returned by Repositories and UseCases to the Presentation layer.
abstract class Failure extends Equatable {
  final String message;
  final dynamic properties; // For additional context or error codes

  const Failure(this.message, [this.properties]);

  @override
  List<Object?> get props => [message, properties];

  @override
  String toString() => '$runtimeType: $message ${properties != null ? properties.toString() : ''}';
}

// General failures
class ServerFailure extends Failure {
  const ServerFailure({String message = "Something went wrong. Please try again later."})
      : super(message);
}

class CacheFailure extends Failure {
  const CacheFailure({String message = "Could not retrieve data from cache. Please check your connection."})
      : super(message);
}

class NetworkFailure extends Failure {
  const NetworkFailure({String message = "No internet connection. Please check your network settings."})
      : super(message);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure({String message = "The requested information could not be found."})
      : super(message);
}

class NoDataFailure extends Failure {
  const NoDataFailure({String message = "No data is available for your request."})
      : super(message);
}

class InputValidationFailure extends Failure {
  const InputValidationFailure({String message = "Invalid input provided."})
      : super(message);
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({String message = "You are not authorized to perform this action."})
      : super(message);
}

class RefreshTokenFailure extends Failure {
  const RefreshTokenFailure({String message = "Session expire login again"})
      : super(message);
}

/// A simple failure class for custom or unexpected errors.
class SimpleFailure extends Failure {
  const SimpleFailure(super.message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

class OtpSendingFailure extends Failure {
  final int? statusCode;
  const OtpSendingFailure(super.message, {this.statusCode});

  @override
  List<Object> get props => [message, statusCode ?? 0];
}