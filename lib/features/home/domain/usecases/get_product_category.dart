import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/service_category.dart';
import '../repositories/home_repository.dart';


class GetProductCategory {
  final HomeRepository repository;

  GetProductCategory({required this.repository});

  Future<Either<Failure,List<ServiceCategory>>> call() async => await repository.getProductCategoryList();
}
