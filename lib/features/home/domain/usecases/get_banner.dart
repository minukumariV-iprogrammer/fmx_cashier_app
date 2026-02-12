import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/banner_entity.dart';
import '../repositories/home_repository.dart';

class GetBannerDetails {
  final HomeRepository repository;
  GetBannerDetails(this.repository);

  Future<Either<Failure, List<BannerEntity>>> call(String forPage) async => await repository.getBannerDetails(forPage);
}