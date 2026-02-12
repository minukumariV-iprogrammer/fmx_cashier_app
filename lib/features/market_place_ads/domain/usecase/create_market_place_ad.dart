import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../classified_ads/domain/entities/created_job.dart';
import '../entities/market_place_ad.dart';
import '../repositories/market_place_ads_repository.dart';

class CreateMarketPlaceAds {
  final MarketPlaceAdsRepository repository;

  CreateMarketPlaceAds({required this.repository});

  Future<Either<Failure,CreatedJobAd >> call(MarketplaceProductAd marketPlace) async {
    final secureDataUseCase = sl<ReadSecureDataUseCase>();
    final stateId = await secureDataUseCase(key: SharedPreferenceKeys.userStateId);
    return await repository.createProductAd(marketPlace, num.parse(stateId ?? "0"));
  }
}