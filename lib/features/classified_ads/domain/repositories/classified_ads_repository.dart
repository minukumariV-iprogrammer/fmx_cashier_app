import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/classified_ad.dart';
import '../entities/created_job.dart';
import '../entities/job_ad.dart';

abstract class ClassifiedAdsRepository {
  Future<Either<Failure, List<JobAd>>> getClassifiedAdsListing(String userId,String fromWho,num pageNumber,String? searchValue);
  Future<Either<Failure, JobAd>> getJobAdDetails(String jobId);
  Future<Either<Failure, CreatedJobAd>> createAd(ClassifiedAd ad,num stateId);
}