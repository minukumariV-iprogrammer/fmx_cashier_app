import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/classified_ad.dart';
import '../../domain/entities/created_job.dart';
import '../../domain/entities/job_ad.dart';
import '../../domain/repositories/classified_ads_repository.dart';
import '../datasource/classified_ads_data_source.dart';
import '../model/classified_ad_request_model.dart';

class ClassifiedAdsRepositoryImpl implements ClassifiedAdsRepository {
  final ClassifiedAdsRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ClassifiedAdsRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo
  });

  @override
  Future<Either<Failure, CreatedJobAd>> createAd(ClassifiedAd ad,num stateId) async {
    if (await networkInfo.isConnected) {
      try {
        final adModel = ClassifiedAdRequestModel.fromEntity(ad);
        final remoteData = await remoteDataSource.createAd(adModel,stateId);
        return Right(remoteData);
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      // Handle the case where there is no network connection.
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, List<JobAd>>> getClassifiedAdsListing(String userId, String froWho, num pageNumber,String? searchValue) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.getClassifiedAds(userId,froWho, pageNumber,searchValue);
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
  Future<Either<Failure, JobAd>> getJobAdDetails(String jobId) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.getJobAdDetails(jobId);
        return Right(remoteData);
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      // Handle the case where there is no network connection.
      return const Left(NetworkFailure());
    }
  }
}