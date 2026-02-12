import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../../../classified_ads/domain/entities/created_job.dart';
import '../entities/market_ad.dart';
import '../entities/market_place_ad.dart';

abstract class MarketPlaceAdsRepository {
  Future<Either<Failure, List<MarkerPlaceAd>>> getMarketplaceAdsListing(String userId,String fromWho,num pageNumber,String categoryId,String? searchValue);
  Future<Either<Failure, MarkerPlaceAd>> getProductAdDetails(String productId);
  Future<Either<Failure, CreatedJobAd>> createProductAd(MarketplaceProductAd ad,num stateId);
}