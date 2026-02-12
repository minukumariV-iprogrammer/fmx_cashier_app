
import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../entities/classified_ad.dart';
import '../entities/created_job.dart';
import '../repositories/classified_ads_repository.dart';

class CreateClassifiedAd {
  final ClassifiedAdsRepository repository;

  CreateClassifiedAd({required this.repository});

  Future<Either<Failure, CreatedJobAd>> call(ClassifiedAd ad) async {
    final secureDataUseCase = sl<ReadSecureDataUseCase>();
    final userId = await secureDataUseCase(key: SharedPreferenceKeys.userStateId);
    return await repository.createAd(ad,num.parse(userId ?? '0'));
  }
}