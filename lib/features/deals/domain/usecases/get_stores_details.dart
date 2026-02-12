import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/store_details_entity.dart';
import '../repositories/deal_repository.dart';

class GetStoresDetails {
  final DealRepository repository;
  GetStoresDetails(this.repository);

  Future<Either<Failure, StoreDetailsEntity>> call(String storeId) async => await repository.getStoreDetails(storeId);
}