import 'dart:convert';

import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../../service_provider/data/models/sp_category_model.dart';
import '../../domain/entities/banner_entity.dart';
import '../../domain/entities/market_place_entity.dart';
import '../../domain/entities/service_category.dart';
import '../../domain/entities/wallet_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasource/home_remote_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  HomeRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<MarketplaceItemEntity>>> getMarketPlace() async {
    if (await networkInfo.isConnected) {
      try {
        final data = await remoteDataSource.getMarketPlace();
        return Right(data);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } on NetworkException {
        return const Left(NetworkFailure());
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: 'No internet connection.'));
    }
  }

  @override
  Future<Either<Failure, WalletEntity>> getWalletDetails(String userId) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteCities = await remoteDataSource.getWalletDetails(userId);
        if(remoteCities.cityName.isEmpty){
          return const Left(ServerFailure(message: 'Something went wrong.'));
        }else{
          return Right(remoteCities);
        }
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } on NetworkException {
        return const Left(NetworkFailure());
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: 'No internet connection.'));
    }
  }

  @override
  Future<Either<Failure, List<BannerEntity>>> getBannerDetails(String forPage) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteBanners = await remoteDataSource.getBannerList(forPage);
        return Right(remoteBanners);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } on NetworkException {
        return const Left(NetworkFailure());
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: 'No internet connection.'));
    }
  }

  @override
  Future<Either<Failure, List<ServiceCategory>>> getProductCategoryList() async {
    final categoryList = await _readProductCategoryList();
    if (categoryList.isNotEmpty) {
      return Right(categoryList);
    }else{
      if (await networkInfo.isConnected) {
        try {
          final remoteBanners = await remoteDataSource.getProductCategories();
          await _saveProductCategoryList(remoteBanners);
          return Right(remoteBanners);
        } on ServerException catch (e) {
          return Left(ServerFailure(message: e.message));
        } on NetworkException {
          return const Left(NetworkFailure());
        } catch (e) {
          return const Left(ServerFailure());
        }
      } else {
        return const Left(NetworkFailure(message: 'No internet connection.'));
      }
    }
  }

  @override
  Future<Either<Failure, List<SPCategoryModel>>> getServiceCategoryList() async {
    final categoryList = await _readServiceCategoryList();
    if (categoryList.isNotEmpty) {
      return Right(categoryList);
    }else{
      if (await networkInfo.isConnected) {
        try {
          final remoteBanners = await remoteDataSource.getServiceCategories();
          await _saveServiceCategoryList(remoteBanners);
          return Right(remoteBanners);
        } on ServerException catch (e) {
          return Left(ServerFailure(message: e.message));
        } on NetworkException {
          return const Left(NetworkFailure());
        } catch (e) {
          return const Left(ServerFailure());
        }
      } else {
        return const Left(NetworkFailure(message: 'No internet connection.'));
      }
    }
  }

  @override
  Future<Either<Failure, String>> saveNewFcmToken(String newFcmToken, String userId) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteBanners = await remoteDataSource.saveNewFcmToken(newFcmToken, userId);
        return Right(remoteBanners);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } on NetworkException {
        return const Left(NetworkFailure());
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: 'No internet connection.'));
    }
  }
}

Future<void> _saveProductCategoryList(List<ServiceCategory> categories) async {
  final categoriesAsMap =
  categories.map((category) => category.toJson()).toList();
  final categoryListJson = jsonEncode(categoriesAsMap);
  final saveData = sl<SaveSecureDataUseCase>();
  await saveData(key: SharedPreferenceKeys.productCategoryList, value: categoryListJson);
}

Future<List<ServiceCategory>> _readProductCategoryList() async {
  final readData = sl<ReadSecureDataUseCase>();
  final categoryListJson = await readData(key: SharedPreferenceKeys.productCategoryList);
  if (categoryListJson != '' && categoryListJson != null) {
    final List<dynamic> categoriesAsDynamic = jsonDecode(categoryListJson);
    return categoriesAsDynamic
        .map((json) => ServiceCategory.fromJson(json))
        .toList();
  } else {
    return [];
  }
}

Future<void> _saveServiceCategoryList(List<SPCategoryModel> categories) async {
  final categoriesAsMap =
  categories.map((category) => category.toJson()).toList();
  final categoryListJson = jsonEncode(categoriesAsMap);
  final saveData = sl<SaveSecureDataUseCase>();
  await saveData(key: SharedPreferenceKeys.serviceCategoryList, value: categoryListJson);
}

Future<List<SPCategoryModel>> _readServiceCategoryList() async {
  final readData = sl<ReadSecureDataUseCase>();
  final categoryListJson = await readData(key: SharedPreferenceKeys.serviceCategoryList);
  if (categoryListJson != '' && categoryListJson != null) {
    final List<dynamic> categoriesAsDynamic = jsonDecode(categoryListJson);
    return categoriesAsDynamic
        .map((json) => SPCategoryModel.fromJson(json))
        .toList();
  } else {
    return [];
  }
}