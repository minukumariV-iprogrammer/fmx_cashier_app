import 'package:get_it/get_it.dart';

import '../data/datasource/pay_data_source.dart';
import '../data/repositories/pay_repository_impl.dart';
import '../domain/repositories/pay_repository.dart';
import '../domain/usecase/create_wallet.dart';
import '../domain/usecase/send_otp_wallet.dart';
import '../domain/usecase/server_status.dart';
import '../presentation/bloc/pay_bloc.dart';

Future<void> initPayDi(GetIt sl) async {

  sl.registerLazySingleton<PayDataSource>(() => PayDataSourceImpl(sl()));

  // Repository
  sl.registerLazySingleton<PayRepository>(() => PayRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()));

  // UseCase
  sl.registerLazySingleton(() => CreateWalletUseCase(sl()));
  sl.registerLazySingleton(() => SendOtpWalletUseCase(sl()));
  sl.registerLazySingleton(() => ServerStatusUseCase(sl()));

  // Bloc
  sl.registerFactory(() => PayBloc(
    createWalletUseCase: sl(),
    sendOtpWalletUseCase: sl(),
    serverStatusUseCase: sl(),
  ));

}
