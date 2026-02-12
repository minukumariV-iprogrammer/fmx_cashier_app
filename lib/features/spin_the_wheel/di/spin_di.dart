import 'package:get_it/get_it.dart';

import '../data/datasources/spin_wheel_remote_data_source.dart';
import '../data/repositories/spin_wheel_repository_impl.dart';
import '../domain/repositories/spin_wheel_repository.dart';
import '../domain/usecases/determine_spin_result.dart';
import '../domain/usecases/get_wheel_config.dart';
import '../domain/usecases/submit_answer_and_get_prize.dart';
import '../presentation/bloc/spin_wheel_bloc.dart';

Future<void> initSpinDi(GetIt sl) async {
  //Data Source
  sl.registerLazySingleton<SpinWheelRemoteDataSource>(
        () => SpinWheelRemoteDataSourceImpl(apiService: sl()),
  );
  // Repositories
  sl.registerLazySingleton<SpinWheelRepository>(
        () => SpinWheelRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetWheelConfig(sl()));
  sl.registerLazySingleton(() => DetermineSpinResult());
  sl.registerLazySingleton(() => SubmitAnswerAndGetPrize(sl()));



  // BLoCs
  sl.registerFactory(
        () => SpinWheelBloc(
      getWheelConfig: sl(),
      determineSpinResult: sl(),
      submitAnswerAndGetPrize: sl(),
    ),
  );

}