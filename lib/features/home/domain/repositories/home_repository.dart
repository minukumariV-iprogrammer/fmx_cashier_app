import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../../../service_provider/data/models/sp_category_model.dart';
import '../entities/banner_entity.dart';
import '../entities/market_place_entity.dart';
import '../entities/service_category.dart';
import '../entities/wallet_entity.dart';

abstract class HomeRepository {
  Future<Either<Failure, WalletEntity>> getWalletDetails(String userId);
  Future<Either<Failure,List<ServiceCategory>>> getProductCategoryList();
  Future<Either<Failure,List<SPCategoryModel>>> getServiceCategoryList();
  Future<Either<Failure, List<MarketplaceItemEntity>>> getMarketPlace();
  Future<Either<Failure, List<BannerEntity>>> getBannerDetails(String forPage);
  Future<Either<Failure, String>> saveNewFcmToken(String newFcmToken,String userId);
}