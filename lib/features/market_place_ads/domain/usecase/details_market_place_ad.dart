import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/market_ad.dart';
import '../repositories/market_place_ads_repository.dart';

class DetailsMarketPlaceAd {
  final MarketPlaceAdsRepository repository;

  DetailsMarketPlaceAd({required this.repository});

  Future<Either<Failure, MarkerPlaceAd>> call(String productId) async => await repository.getProductAdDetails(productId);
}