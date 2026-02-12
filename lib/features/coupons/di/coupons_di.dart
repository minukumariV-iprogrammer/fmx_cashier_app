import 'package:get_it/get_it.dart';

import '../data/datasource/coupons_data_source.dart';
import '../data/repositories/coupons_repository_impl.dart';
import '../domain/repositories/coupons_repository.dart';
import '../domain/usecase/get_announcment.dart';
import '../domain/usecase/get_coupons.dart';
import '../presentation/anousment_cubit/anousment_cubit.dart';
import '../presentation/bloc/coupons_bloc.dart';
import '../presentation/cubit/tab_coupons_cubit.dart';

Future<void> initCouponsDi(GetIt sl) async {

  sl.registerLazySingleton(() => GetCoupons(sl()));
  sl.registerLazySingleton(() => GetAnnouncment(sl()));

  sl.registerFactory(() => CouponsBloc(getCouponsUseCase: sl()));
  sl.registerFactory(() => AnousmentCubit(getAnnouncment: sl()));
  sl.registerFactory(() => TabCouponsCubit());

  sl.registerLazySingleton<CouponsRepository>(() => CouponsRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()));
  sl.registerLazySingleton<CouponsDataSource>(() => CouponsDataSourceImpl(sl()));

}
