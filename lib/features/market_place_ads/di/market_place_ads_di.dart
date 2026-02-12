import 'package:get_it/get_it.dart';

import '../data/datasource/market_place_ads_data_source.dart';
import '../data/repositories/market_place_ads_repository_impl.dart';
import '../domain/repositories/market_place_ads_repository.dart';
import '../domain/usecase/create_market_place_ad.dart';
import '../domain/usecase/details_market_place_ad.dart';
import '../domain/usecase/list_market_place_ad.dart';
import '../presentation/bloc/create_product/create_market_place_ad_bloc.dart';
import '../presentation/bloc/view_ad/market_place_ads_bloc.dart';

Future<void> initMarketPlaceDi(GetIt sl) async {
  //Data Source
  sl.registerLazySingleton<MarketPlaceAdsRemoteDataSource>(() => MarketPlaceAdsRemoteDataSourceImpl(apiService: sl()));
  // Repositories
  sl.registerLazySingleton<MarketPlaceAdsRepository>(() => MarketPlaceAdsRepositoryImpl(remoteDataSource: sl(),networkInfo: sl()));

  // Use cases
  sl.registerLazySingleton(() => CreateMarketPlaceAds(repository: sl()));
  sl.registerLazySingleton(() => DetailsMarketPlaceAd(repository: sl()));
  sl.registerLazySingleton(() => ListMarketPlaceAd(repository: sl()));

  // BLoCs
  sl.registerFactory(() => CreateMarketPlaceAdBloc(createMarketPlaceAds: sl()));
  sl.registerFactory(() => MarketPlaceAdsBloc(listMarketPlaceAd: sl(), detailsMarketPlaceAd: sl()));
}