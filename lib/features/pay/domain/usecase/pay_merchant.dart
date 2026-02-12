import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/transfer_entity.dart';
import '../repositories/pay_repository.dart';

class PayMerchantUseCase {
  final PayRepository repository;
  PayMerchantUseCase(this.repository);

  Future<Either<Failure, String>> call(TransferEntity entity) async => await repository.payMerchant(entity);
}