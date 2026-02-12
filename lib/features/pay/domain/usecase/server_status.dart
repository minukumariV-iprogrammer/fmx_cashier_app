import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../repositories/pay_repository.dart';

class ServerStatusUseCase {
  final PayRepository repository;
  ServerStatusUseCase(this.repository);

  Future<Either<Failure, String>> call() async => await repository.serverStatus();
}