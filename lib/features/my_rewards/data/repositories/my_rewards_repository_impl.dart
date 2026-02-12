import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/rewards_history_entity.dart';
import '../../domain/repositories/my_rewards_repository.dart';
import '../datasource/my_rewards_data_source.dart';

class MyRewardsRepositoryImpl implements MyRewardsRepository {
  final MyRewardsDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  MyRewardsRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, RewardsHistoryEntity>> getRewardsHistory({
    required int page,
    required int limit,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.getRewardsHistory(
          page: page,
          limit: limit,
        );
        return Right(remoteData);
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }
}
