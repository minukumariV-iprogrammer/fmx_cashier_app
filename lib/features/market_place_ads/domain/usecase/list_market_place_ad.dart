import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../entities/market_ad.dart';
import '../repositories/market_place_ads_repository.dart';

class ListMarketPlaceAd {
  final MarketPlaceAdsRepository repository;

  ListMarketPlaceAd({required this.repository});

  Future<Either<Failure, List<MarkerPlaceAd>>> call(String fromWho,num pageNumber,String categoryId,String? searchValue) async {
    final readData = sl<ReadSecureDataUseCase>();
    final userId = await readData(key: SharedPreferenceKeys.userId);
    return await repository.getMarketplaceAdsListing(userId ?? "",fromWho,pageNumber,categoryId,searchValue);
  }
}