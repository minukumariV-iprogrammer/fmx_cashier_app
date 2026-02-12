import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../repositories/pay_repository.dart';

class CreateWalletUseCase {
  final PayRepository repository;
  CreateWalletUseCase(this.repository);

  Future<Either<Failure, String>> call() async => await repository.createWallet();
}