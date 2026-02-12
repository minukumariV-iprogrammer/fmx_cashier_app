import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/promotions_details_entity.dart';
import '../repositories/deal_repository.dart';

class GetPromotionsDetails {
  final DealRepository repository;
  GetPromotionsDetails(this.repository);

  Future<Either<Failure, PromotionsDetailsEntity>> call(String storeId,String promotionsId) async => await repository.getPromotionDetails(storeId,promotionsId);
}