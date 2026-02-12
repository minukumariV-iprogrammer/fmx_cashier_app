import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/shared_entity.dart';
import '../repositories/coupons_repository.dart';

class GetCoupons {
  final CouponsRepository repository;
  GetCoupons(this.repository);

  Future<Either<Failure, SharedEntity>> call(String selectedFilter, num pageNumber) async => await repository.getCoupons(selectedFilter, pageNumber);
}