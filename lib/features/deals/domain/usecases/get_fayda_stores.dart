import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/fayda_store_entity.dart';
import '../repositories/deal_repository.dart';

class GetFaydaStores {
  final DealRepository repository;
  GetFaydaStores(this.repository);

  Future<Either<Failure, List<FaydaStoreEntity>>> call(String categoryId, num pageNumber,String? searchValue,String? from) async => await repository.getFaydaStores(categoryId, pageNumber,searchValue,from);
}