import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../../../service_provider/data/models/sp_category_model.dart';
import '../repositories/home_repository.dart';


class GetServiceCategory {
  final HomeRepository repository;

  GetServiceCategory({required this.repository});

  Future<Either<Failure,List<SPCategoryModel>>> call() async => await repository.getServiceCategoryList();
}
