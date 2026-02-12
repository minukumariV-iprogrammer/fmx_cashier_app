import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../../classified_ads/domain/entities/created_job.dart';
import '../../domain/entities/market_ad.dart';
import '../../domain/entities/market_place_ad.dart';
import '../../domain/repositories/market_place_ads_repository.dart';
import '../datasource/market_place_ads_data_source.dart';
import '../model/market_place_ad_request_model.dart';
class MarketPlaceAdsRepositoryImpl implements MarketPlaceAdsRepository {
  final MarketPlaceAdsRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  MarketPlaceAdsRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo
  });

  @override
  Future<Either<Failure, CreatedJobAd>> createProductAd(MarketplaceProductAd ad,num stateId) async {
      if (await networkInfo.isConnected) {
        try {
         final adModel = MarketplaceRequestModel.fromEntity(ad);
         final remoteData = await remoteDataSource.createProductAd(adModel,stateId);
          return Right(remoteData);
        } on ServerException {
          return const Left(ServerFailure(message: "A request with the same service category already exists and is not declined."));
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
  Future<Either<Failure, List<MarkerPlaceAd>>> getMarketplaceAdsListing(String userId, String forWho, num pageNumber,String categoryId,String? searchValue) async {
      if (await networkInfo.isConnected) {
        try {
          final remoteData = await remoteDataSource.getMarketplaces(userId,forWho, pageNumber,categoryId,searchValue);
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
  Future<Either<Failure, MarkerPlaceAd>> getProductAdDetails(String productId) async {
      if (await networkInfo.isConnected) {
        try {
          final remoteData = await remoteDataSource.getProductAdDetails(productId);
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