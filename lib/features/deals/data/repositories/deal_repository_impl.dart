import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/fayda_store_entity.dart';
import '../../domain/entities/promotions_details_entity.dart';
import '../../domain/entities/promotions_entity.dart';
import '../../domain/entities/store_details_entity.dart';
import '../../domain/entities/store_entity.dart';
import '../../domain/repositories/deal_repository.dart';
import '../data_source/deals_remote_data_source.dart';

class DealRepositoryImpl implements DealRepository {
  final DealRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  DealRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<PromotionsEntity>>> getAllPromotions(String moduleName, String dealType, String categoryId, num pageNumber,String? searchValue,bool? isFavorite, String? sortBy) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.getAllPromotions(moduleName, dealType, categoryId,pageNumber,searchValue,isFavorite, sortBy);
        return Right(remoteData);
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, PromotionsDetailsEntity>> getPromotionDetails(String storeId, String promotionId) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.getPromotionDetails(storeId, promotionId);
        if(remoteData.dealId.isNotEmpty){
          return Right(remoteData);
        }else{
          return const Left(ServerFailure());
        }
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, StoreDetailsEntity>> getStoreDetails(String storeId) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.getStoreDetails(storeId);
        if(remoteData.id.isNotEmpty){
          return Right(remoteData);
        }else{
          return const Left(ServerFailure());
        }
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, List<StoreEntity>>> getStoreWithPromotions(String moduleName, String categoryId, num pageNumber,String? searchValue) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.getStoreWithPromotions(moduleName, categoryId, pageNumber,searchValue);
        return Right(remoteData);
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, String>> addRemoveFavorite(String promotionId, bool isFavorite) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.addRemoveFavorite(promotionId, isFavorite);
        return Right(remoteData);
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, List<FaydaStoreEntity>>> getFaydaStores(String categoryId, num pageNumber,String? searchValue,String? from) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.getFaydaStores(categoryId, pageNumber,searchValue,from);
        return Right(remoteData);
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

}
