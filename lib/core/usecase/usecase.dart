import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../network/errors/failure.dart';

/// Abstract class for Use Cases.
/// [Type] is the success return type of the use case.
/// [Params] is the type of parameters required by the use case.
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// A class to represent no parameters for a use case.
class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}

abstract class UseCaseWithParams<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}