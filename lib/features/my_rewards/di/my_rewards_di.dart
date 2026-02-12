import '../../../../core/di/service_locator.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/network_info.dart';
import '../data/datasource/my_rewards_data_source.dart';
import '../data/repositories/my_rewards_repository_impl.dart';
import '../domain/repositories/my_rewards_repository.dart';
import '../domain/usecases/get_rewards_history_usecase.dart';
import '../presentation/bloc/my_rewards_bloc.dart';

void initMyRewards() {
  // Data source
  sl.registerLazySingleton<MyRewardsDataSource>(
    () => MyRewardsDataSourceImpl(sl<ApiService>()),
  );

  // Repository
  sl.registerLazySingleton<MyRewardsRepository>(
    () => MyRewardsRepositoryImpl(
      remoteDataSource: sl<MyRewardsDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  // Use case
  sl.registerLazySingleton(() => GetRewardsHistoryUseCase(sl<MyRewardsRepository>()));

  // Bloc
  sl.registerFactory(() => MyRewardsBloc(
    getRewardsHistoryUseCase: sl<GetRewardsHistoryUseCase>(),
  ));
}
