import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/store_entity.dart';
import '../repositories/deal_repository.dart';

class GetStoresWithPromotions {
  final DealRepository repository;
  GetStoresWithPromotions(this.repository);

  Future<Either<Failure, List<StoreEntity>>> call(String moduleName, String categoryId, num pageNumber,String? searchValue) async => await repository.getStoreWithPromotions(moduleName, categoryId, pageNumber,searchValue);
}