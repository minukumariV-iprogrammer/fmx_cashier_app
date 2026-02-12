import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/fayda_store_entity.dart';
import '../entities/promotions_details_entity.dart';
import '../entities/promotions_entity.dart';
import '../entities/store_details_entity.dart';
import '../entities/store_entity.dart';


abstract class DealRepository {
  Future<Either<Failure, List<StoreEntity>>> getStoreWithPromotions(String moduleName,String categoryId,num pageNumber,String? searchValue);
  Future<Either<Failure, StoreDetailsEntity>> getStoreDetails(String storeId);
  Future<Either<Failure, List<PromotionsEntity>>> getAllPromotions(String moduleName,String dealType,String categoryId,num pageNumber,String? searchValue,bool? isFavorite, String? sortBy);
  Future<Either<Failure, PromotionsDetailsEntity>> getPromotionDetails(String storeId,String promotionId);
  Future<Either<Failure, String>> addRemoveFavorite(String promotionId,bool isFavorite);
  Future<Either<Failure, List<FaydaStoreEntity>>> getFaydaStores(String categoryId,num pageNumber,String? searchValue,String? from);
}
