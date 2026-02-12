import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/reward_entity.dart';
import '../../domain/repositories/reward_calculator_repository.dart';
import '../datasource/reward_calculator_data_source.dart';

class RewardCalculatorRepositoryImpl implements RewardCalculatorRepository {
  final RewardCalculatorRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  RewardCalculatorRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, RewardEntity>> getStoreReward(num storeSubcategoryMappingId, num mrp, String storeId) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.getStoreReward(storeSubcategoryMappingId, mrp, storeId);
        return Right(remoteData);
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

}