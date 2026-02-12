import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/reward_entity.dart';

abstract class RewardCalculatorRepository {
  Future<Either<Failure, RewardEntity>> getStoreReward(
      num storeSubcategoryMappingId,
      num mrp,
      String storeId);
}
