
import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/job_ad.dart';
import '../repositories/classified_ads_repository.dart';

class DetailsCreateClassifiedAd {
  final ClassifiedAdsRepository repository;

  DetailsCreateClassifiedAd({required this.repository});

  Future<Either<Failure, JobAd>> call(String jobId) async => await repository.getJobAdDetails(jobId);
}