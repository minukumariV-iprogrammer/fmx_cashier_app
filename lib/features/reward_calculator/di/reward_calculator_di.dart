import 'package:get_it/get_it.dart';

import '../data/datasource/reward_calculator_data_source.dart';
import '../data/repositories/reward_calculator_repository_impl.dart';
import '../domain/repositories/reward_calculator_repository.dart';
import '../domain/usecase/get_rewards_usecase.dart';
import '../domain/usecase/get_store_usecase.dart';
import '../presentation/bloc/reward_calculator_bloc.dart';

Future<void> initRewardDi(GetIt sl) async {

  sl.registerLazySingleton<RewardCalculatorRemoteDataSource>(
      () => RewardCalculatorRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<RewardCalculatorRepository>(
      () => RewardCalculatorRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );

  sl.registerLazySingleton(() => GetStoresUsercase(sl()));
  sl.registerLazySingleton(() => GetRewardsUsecase(sl()));

  sl.registerFactory(() => RewardCalculatorBloc(sl(),sl()));
}
