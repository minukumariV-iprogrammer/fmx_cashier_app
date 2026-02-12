import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../repositories/deal_repository.dart';

class AddRemoveFavorite {
  final DealRepository repository;
  AddRemoveFavorite(this.repository);

  Future<Either<Failure, String>> call(String promotionId,bool isFavorite) async => await repository.addRemoveFavorite(promotionId,isFavorite);
}