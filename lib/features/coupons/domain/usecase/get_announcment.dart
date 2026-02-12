import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../repositories/coupons_repository.dart';

class GetAnnouncment {
  final CouponsRepository repository;
  GetAnnouncment(this.repository);

  Future<Either<Failure, String>> call() async => await repository.getAnnouncement();
}