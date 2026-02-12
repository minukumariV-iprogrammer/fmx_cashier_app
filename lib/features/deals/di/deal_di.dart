import 'package:get_it/get_it.dart';

import '../data/data_source/deals_remote_data_source.dart';
import '../data/repositories/deal_repository_impl.dart';
import '../domain/repositories/deal_repository.dart';
import '../domain/usecases/add_remove_favorite.dart';
import '../domain/usecases/get_all_promotions.dart';
import '../domain/usecases/get_fayda_stores.dart';
import '../domain/usecases/get_promotions_details.dart';
import '../domain/usecases/get_stores_details.dart';
import '../domain/usecases/get_stores_with_promotions.dart';
import '../presentation/bloc/deal/deals_bloc.dart';
import '../presentation/bloc/fayda_store/fayda_store_bloc.dart';
import '../presentation/cubit/favorite/favorite_cubit.dart';

Future<void> initDealDi(GetIt sl) async {
  sl.registerLazySingleton<DealRemoteDataSource>(
    () => DealRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<DealRepository>(
    () => DealRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );

  sl.registerLazySingleton(() => GetAllPromotions(sl()));
  sl.registerLazySingleton(() => GetPromotionsDetails(sl()));
  sl.registerLazySingleton(() => GetStoresWithPromotions(sl()));
  sl.registerLazySingleton(() => GetStoresDetails(sl()));
  sl.registerLazySingleton(() => AddRemoveFavorite(sl()));
  sl.registerLazySingleton(() => GetFaydaStores(sl()));

  sl.registerFactory(
    () => DealBloc(
      getPromotionsUseCase: sl(),
      getPromotionsDetailsUseCase: sl(),
      getStoresWithPromotionsUseCase: sl(),
      getStoresDetailsUseCase: sl(),
    ),
  );
  sl.registerFactory(() => FavoriteCubit(addRemoveFavorite: sl()));
  sl.registerFactory(() => FaydaStoreBloc(
    getStoresDetailsUseCase: sl(),
    getFaydaStoresUseCase: sl(),
  ));
}
