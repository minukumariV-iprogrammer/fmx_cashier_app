import 'package:get_it/get_it.dart';

import '../../pay/domain/usecase/pay_merchant.dart';
import '../../pay/domain/usecase/verify_otp_wallet.dart';
import '../data/datasource/auth_remote_data_source.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/usecase/get_app_init.dart';
import '../domain/usecase/get_faqs.dart';
import '../domain/usecase/get_tnc.dart';
import '../domain/usecase/referral_code_usecase.dart';
import '../domain/usecase/resend_otp_usecase.dart';
import '../domain/usecase/send_otp_usecase.dart';
import '../domain/usecase/verify_otp_usecase.dart';
import '../presentation/bloc/help/help_support_bloc.dart';
import '../presentation/bloc/login/login_bloc.dart';
import '../presentation/bloc/otp/otp_bloc.dart';
import '../presentation/cubit/app_inti_cubit.dart';

Future<void> initAuthDi(GetIt sl) async {
  //Data Source
  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(), tokenService: sl(),
    ),
  );
  // Use cases
  sl.registerLazySingleton<SendOtpUseCase>(() => SendOtp(sl()));
  sl.registerLazySingleton<VerifyOtpUseCase>(() => VerifyOtp(sl()));
  sl.registerLazySingleton(() => VerifyOtpWalletUseCase(sl()));
  sl.registerLazySingleton<PayMerchantUseCase>(() => PayMerchantUseCase(sl()));
  sl.registerLazySingleton<ResendOtpUseCase>(() => ResendOtp(sl()));
  sl.registerLazySingleton<ReferralCodeUseCase>(() => ReferralCode(sl()));
  sl.registerLazySingleton<GetFaqs>(() => GetFaqs(sl()));
  sl.registerLazySingleton(() => GetTnc(sl()));
  sl.registerLazySingleton(() => GetAppInit(sl()));




  // Bloc

  sl.registerFactory(
        () => LoginBloc(sendOtpUseCase: sl(),referralCodeUseCase: sl()),
  );
  sl.registerFactory(() => HelpSupportBloc(getFaqs: sl()));
  sl.registerFactory(() => AppIntiCubit(getTnc: sl(), getAppInit: sl()));

  sl.registerFactoryParam<OtpBloc, String, String?>(
        (String phoneNumber, String? referralCode) => OtpBloc(
      phoneNumber: phoneNumber,
      referralCode: referralCode,
      verifyOtpUseCase: sl(),
      resendOtpUseCase: sl(), verifyOtpWalletUseCase: sl(),
          payMerchantUseCase: sl(),
    ),
  );


}