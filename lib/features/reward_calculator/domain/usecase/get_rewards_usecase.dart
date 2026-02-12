import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/reward_entity.dart';
import '../repositories/reward_calculator_repository.dart';

class GetRewardsUsecase {
  final RewardCalculatorRepository repository;
  GetRewardsUsecase(this.repository);

  Future<Either<Failure, RewardEntity>> call(
      num storeSubcategoryMappingId,
      num mrp,
      String storeId) async => await repository.getStoreReward(storeSubcategoryMappingId,mrp,storeId);
}
