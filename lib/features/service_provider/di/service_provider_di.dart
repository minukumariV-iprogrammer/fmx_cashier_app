import 'package:get_it/get_it.dart';

import '../data/datasoure/service_provider_data_source.dart';
import '../data/repositories/service_provider_repository_impl.dart';
import '../domain/repositories/service_provider_repository.dart';
import '../domain/usecase/create_service_provider.dart';
import '../domain/usecase/get_service_provider.dart';
import '../domain/usecase/get_work_area.dart';
import '../presentation/bloc/view_sp/service_provider_bloc.dart';
import '../presentation/my_role/bloc/my_role_bloc.dart';
import '../presentation/service_provider_detail/bloc/service_provider_detail_bloc.dart';

Future<void> initServiceProviderDi(GetIt sl) async {
  sl.registerLazySingleton<ServiceProviderDataSource>(
    () => ServiceProviderDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<ServiceProviderRepository>(
    () => ServiceProviderRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  sl.registerLazySingleton(() => CreateServiceProvider(sl()));
  sl.registerLazySingleton(() => GetServiceProviderList(sl()));
  sl.registerLazySingleton(() => FetchWorkArea(sl()));
  sl.registerFactory(() => ServiceProviderBloc(getServiceProviderList: sl()));
  sl.registerFactory(() => ServiceProviderDetailBloc());
  sl.registerFactory(() => MyRoleBloc(createServiceProvider: sl(), fetchWorkArea: sl(), getServiceCategory: sl()));
}
