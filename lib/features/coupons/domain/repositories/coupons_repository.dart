import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/shared_entity.dart';

abstract class CouponsRepository {
  Future<Either<Failure, SharedEntity>> getCoupons(String selectedFilter, num pageNumber);
  Future<Either<Failure, String>> getAnnouncement();
}