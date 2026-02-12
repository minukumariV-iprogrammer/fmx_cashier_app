import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/market_place_entity.dart';
import '../repositories/home_repository.dart';

class GetMarketPlace {
  final HomeRepository repository;
  GetMarketPlace(this.repository);

  Future<Either<Failure, List<MarketplaceItemEntity>>> call() async => await repository.getMarketPlace();
}