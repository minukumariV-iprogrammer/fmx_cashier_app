import 'package:get_it/get_it.dart';

import '../data/datasource/classified_ads_data_source.dart';
import '../data/repositories/classified_ads_repository_impl.dart';
import '../domain/repositories/classified_ads_repository.dart';
import '../domain/usecase/create_classified_ad.dart';
import '../domain/usecase/details_classified_ad.dart';
import '../domain/usecase/list_classified_ad.dart';
import '../presentation/bloc/create_ad/create_ad_bloc.dart';
import '../presentation/bloc/view_ad/classified_ads_bloc.dart';

Future<void> initClassifiedAdsDi(GetIt sl) async {
  //Data Source
  sl.registerLazySingleton<ClassifiedAdsRemoteDataSource>(() => ClassifiedAdsRemoteDataSourceImpl(apiService: sl()));
  // Repositories
  sl.registerLazySingleton<ClassifiedAdsRepository>(() => ClassifiedAdsRepositoryImpl(remoteDataSource: sl(),networkInfo: sl()));

  // Use cases
  sl.registerLazySingleton(() => CreateClassifiedAd(repository: sl()));
  sl.registerLazySingleton(() => DetailsCreateClassifiedAd(repository: sl()));
  sl.registerLazySingleton(() => ListCreateClassifiedAd(repository: sl()));

  // BLoCs
  sl.registerFactory(() => CreateAdBloc(createClassifiedAd: sl()));
  sl.registerFactory(() => ClassifiedAdsBloc(listCreateClassifiedAd: sl(), detailsCreateClassifiedAd: sl()));
}