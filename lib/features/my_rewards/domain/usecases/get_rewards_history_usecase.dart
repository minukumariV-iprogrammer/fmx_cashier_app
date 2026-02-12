import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/rewards_history_entity.dart';
import '../repositories/my_rewards_repository.dart';

class GetRewardsHistoryUseCase {
  final MyRewardsRepository repository;

  GetRewardsHistoryUseCase(this.repository);

  Future<Either<Failure, RewardsHistoryEntity>> call({
    required int page,
    required int limit,
  }) async {
    return await repository.getRewardsHistory(
      page: page,
      limit: limit,
    );
  }
}
