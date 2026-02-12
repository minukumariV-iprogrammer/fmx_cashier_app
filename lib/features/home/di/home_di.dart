import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../core/constants/constant.dart';
import '../data/datasource/home_remote_data_source.dart';
import '../data/repositories/home_repository_impl.dart';
import '../domain/repositories/home_repository.dart';
import '../domain/usecases/get_banner.dart';
import '../domain/usecases/get_martket_place.dart';
import '../domain/usecases/get_product_category.dart';
import '../domain/usecases/get_service_category.dart';
import '../domain/usecases/get_wallet_details.dart';
import '../domain/usecases/save_new_fcm_token.dart';
import '../presentation/cubit/banner/banner_cubit.dart';
import '../presentation/cubit/categories/product_categories_cubit.dart';
import '../presentation/cubit/events/events_cubit.dart';
import '../presentation/cubit/fcm/fcm_cubit.dart';
import '../presentation/cubit/home_dialogs_cubit.dart';
import '../presentation/cubit/jobs/jobs_cubit.dart';
import '../presentation/cubit/market_place/market_place_cubit.dart';
import '../presentation/cubit/service_category/service_categories_cubit.dart';
import '../presentation/cubit/stores/stores_cubit.dart';
import '../presentation/cubit/wallet/get_wallet_cubit.dart';

Future<void> initHomeDi(GetIt sl) async {

  sl.registerLazySingleton<ValueNotifier<int>>(() => ValueNotifier(0), instanceName: Constant.cityChangeNotifier);
  //Data Source
  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetWalletDetails(sl()));
  sl.registerLazySingleton(() => GetMarketPlace(sl()));
  sl.registerLazySingleton(() => GetBannerDetails(sl()));
  sl.registerLazySingleton(() => GetProductCategory(repository: sl()));
  sl.registerLazySingleton(() => GetServiceCategory(repository: sl()));
  sl.registerLazySingleton(() => SaveNewFcmToken(sl()));

  // Bloc
  sl.registerFactory(() => GetWalletCubit(getWalletDetails: sl()));
  sl.registerFactory(() => JobsCubit(getClassifiedJobs: sl()));
  sl.registerFactory(() => StoresCubit(getFaydaStores: sl()));
  sl.registerFactory(() => MarketPlaceCubit(getMarketPlaceUseCase: sl()));
  sl.registerFactory(() => EventsCubit(getUpcomingEvents: sl()));
  sl.registerFactory(() => BannerCubit(sl()));
  sl.registerFactory(() => ProductCategoriesCubit(getProductCategory: sl()));
  sl.registerFactory(() => ServiceCategoriesCubit(getServiceCategory: sl()));
  sl.registerFactory(() => FcmCubit(saveNewFcmTokenUseCase: sl()));
  sl.registerFactory(() => HomeDialogsCubit());
}
