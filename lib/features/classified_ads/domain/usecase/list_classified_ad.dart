
import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../entities/job_ad.dart';
import '../repositories/classified_ads_repository.dart';

class ListCreateClassifiedAd {
  final ClassifiedAdsRepository repository;

  ListCreateClassifiedAd({required this.repository});

  Future<Either<Failure, List<JobAd>>> call(String fromWho,num pageNumber,String? searchValue) async {
    final readData = sl<ReadSecureDataUseCase>();
    final userId = await readData(key: SharedPreferenceKeys.userId);
    return await repository.getClassifiedAdsListing(userId ?? "",fromWho,pageNumber,searchValue);
  }
}