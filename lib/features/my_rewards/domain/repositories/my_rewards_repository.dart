import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/rewards_history_entity.dart';

abstract class MyRewardsRepository {
  Future<Either<Failure, RewardsHistoryEntity>> getRewardsHistory({
    required int page,
    required int limit,
  });
}
