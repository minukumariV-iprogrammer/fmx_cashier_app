import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/promotions_entity.dart';
import '../repositories/deal_repository.dart';

class GetAllPromotions {
  final DealRepository repository;
  GetAllPromotions(this.repository);

  Future<Either<Failure, List<PromotionsEntity>>> call(String moduleName,String dealType, String categoryId, num pageNumber,String? searchValue,bool? isFavorite, String? sortBy) async => await repository.getAllPromotions(moduleName,dealType, categoryId, pageNumber,searchValue,isFavorite, sortBy);
}