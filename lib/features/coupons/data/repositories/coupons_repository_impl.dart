import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/shared_entity.dart';
import '../../domain/repositories/coupons_repository.dart';
import '../datasource/coupons_data_source.dart';

class CouponsRepositoryImpl implements CouponsRepository {
  final CouponsDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CouponsRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });


  @override
  Future<Either<Failure,SharedEntity>> getCoupons(String selectedFilter, num pageNumber) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.getCouponsList(selectedFilter, pageNumber);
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

  @override
  Future<Either<Failure, String>> getAnnouncement() async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.getAnnouncement();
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