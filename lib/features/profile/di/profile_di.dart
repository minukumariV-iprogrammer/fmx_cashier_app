import 'package:get_it/get_it.dart';

import '../data/repositories/profile_repository_impl.dart';
import '../data/source/profile_remote_data_source.dart';
import '../domain/repositories/profile_repository.dart';
import '../domain/usecase/delete_account_usecase.dart';
import '../domain/usecase/get_cities.dart';
import '../domain/usecase/get_user_profile.dart';
import '../domain/usecase/logout_usecase.dart';
import '../domain/usecase/save_city.dart';
import '../domain/usecase/save_user_profile.dart';
import '../presentation/bloc/location_selection/location_selection_bloc.dart';
import '../presentation/bloc/profile/profile_bloc.dart';
import '../presentation/cubit/city_loader_cubit.dart';

Future<void> initProfileDi(GetIt sl) async {
  //Data Source
  sl.registerLazySingleton<ProfileRemoteDataSource>(
          () => ProfileRemoteDataSourceImpl(apiService: sl()));
  // Repositories
  sl.registerLazySingleton<ProfileRepository>(
          () => ProfileRepositoryImpl(networkInfo: sl(),remoteDataSource: sl()));

  // Use cases
  sl.registerLazySingleton(() => SaveUserProfile(sl()));
  sl.registerLazySingleton(() => GetCities(sl()));
  sl.registerLazySingleton(() => SaveCity(sl()));
  sl.registerLazySingleton(() => GetUserProfile(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => DeleteAccountUseCase(sl()));
  // Bloc
  sl.registerFactory(() => ProfileBloc(saveUserProfile: sl(),getUserProfile: sl(),logoutUseCase: sl(),deleteAccountUseCase: sl()));
  sl.registerFactory(() => CityLoaderCubit(getCitiesUseCase: sl()));
  sl.registerFactory(() => LocationSelectionBloc(saveCityUseCase: sl()));
}