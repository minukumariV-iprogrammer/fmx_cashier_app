import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart'; // For kDebugMode
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart'; // Service locator package
import 'package:logger/logger.dart'; // Logging package
import 'package:shared_preferences/shared_preferences.dart'; // For simple data persistence

// Imports for feature-specific dependency injection modules.
import '../../config/flavor_config.dart';
import '../../features/classified_ads/di/classified_ads_di.dart' as classified_ads_di;
import '../../features/coupons/di/coupons_di.dart' as coupons_di;
import '../../features/dashboard/cubit/bottom_nav_cubit.dart'; // Cubit for bottom navigation
import '../../features/deals/di/deal_di.dart' as deal_di;
import '../../features/home/di/home_di.dart' as home_di; // DI for home feature
import '../../features/language_selection/presentation/bloc/language_bloc.dart'; // BLoC for language selection
import '../../features/market_place_ads/di/market_place_ads_di.dart' as market_place_di;
import '../../features/my_rewards/di/my_rewards_di.dart' as my_rewards_di;
import '../../features/onboarding/di/auth_di.dart' as auth_di;
import '../../features/onboarding/domain/usecase/refresh_token_usecase.dart'; // Use case for refreshing auth tokens
import '../../features/pay/di/pay_di.dart' as pay_di;
import '../../features/profile/di/profile_di.dart' as profile_di;
import '../../features/reward_calculator/di/reward_calculator_di.dart' as reward_calculator;
import '../../features/service_provider/di/service_provider_di.dart' as sp_di; // DI for service provider feature
import '../../features/spin_the_wheel/di/spin_di.dart' as spin_di;
import '../../features/upcoming_event/di/event_di.dart' as event_di;
import '../cubit/tab_cubit.dart';
import '../deep_linking/deep_link_service.dart'; // Service for handling deep links
import '../helper/image_upload_helper/di/image_upload_di.dart' as image_upload_di; // DI for image upload feature
// Imports for core functionalities.
import '../network/api_service.dart'; // Service for making API calls
import '../network/dio_client.dart'; // Custom Dio client for network requests
import '../network/encryption/encryption_service.dart'; // Service for handling encryption/decryption
import '../network/errors/dialog_service.dart'; // Service for displaying dialogs (likely error dialogs)
import '../network/network_info.dart'; // Utility to check network connectivity
import '../network/token_service.dart'; // Service for managing authentication tokens
import '../repositories/secure_storage_repository.dart'; // Repository for secure storage operations
import '../repositories/secure_storage_repository_impl.dart'; // Implementation of secure storage repository
import '../security/security_service.dart'; // Service for device security checks
// Imports for core use cases related to secure storage.
import '../usecase/delete_all_secure_data_usecase.dart';
import '../usecase/delete_secure_data_usecase.dart';
import '../usecase/read_secure_data_usecase.dart';
import '../usecase/save_secure_data_usecase.dart';

/// Global instance of GetIt service locator.
///
/// This instance is used throughout the application to retrieve registered dependencies.
final sl = GetIt.instance; // sl is a common abbreviation for Service Locator

/// Initializes all application dependencies.
///
/// This function is responsible for registering all the necessary services,
/// repositories, use cases, BLoCs/Cubits, and other utilities with the
/// [sl] service locator. It organizes registrations into core functionalities
/// and feature-specific modules.
Future<void> initializeDependencies() async {
  // --- Core Dependencies ---
  // These are fundamental services and utilities used across multiple features.

  // Secure Storage: For storing sensitive data like auth tokens.
  sl.registerLazySingleton<
      FlutterSecureStorage>(() => const FlutterSecureStorage());
  sl.registerLazySingleton<SecureStorageRepository>(() =>
      SecureStorageRepositoryImpl(sl()));
  sl.registerLazySingleton(() => SaveSecureDataUseCase(sl()));
  sl.registerLazySingleton(() => ReadSecureDataUseCase(sl()));
  sl.registerLazySingleton(() => DeleteSecureDataUseCase(sl()));
  sl.registerLazySingleton(() => DeleteAllSecureDataUseCase(sl()));

  // Authentication & Token Management
  sl.registerLazySingleton(() =>
      RefreshTokenUseCase(
          sl())); // Use case for refreshing authentication tokens.
  sl.registerLazySingleton(() =>
      TokenService(sl())); // Service for managing access and refresh tokens.

  // Encryption Service: For handling request/response encryption.
  sl.registerLazySingleton(() => EncryptionService()); // Service for encryption/decryption.

  // Dialog Service: For showing global dialogs (e.g., error messages).
  sl.registerLazySingleton(() => DialogService());

  // Deep Link Service: For handling deep links and app links.
  sl.registerLazySingleton(() => DeepLinkService());

  // Security Service: For device integrity checks (root/jailbreak detection).
  sl.registerLazySingleton(() => SecurityService.instance);

  // Network Connectivity
  sl.registerLazySingleton(() =>
      Connectivity()); // Provides information about network status.
  sl.registerLazySingleton<NetworkInfo>(() =>
      NetworkInfoImpl(
          sl())); // Implementation for checking network connectivity.

  // API Client & Services
  sl.registerLazySingleton<ApiService>(() => ApiService(sl<DioClient>().dio)); // Service to interact with the backend API.
 // sl.registerLazySingleton<DioClient>(() => DioClient(sl(), sl())); // Custom Dio client with interceptors (e.g., for auth).
  sl.registerSingletonAsync<DioClient>(() async => await DioClient.createAsync(
      logger: sl<Logger>(),
      baseUrl: FlavorConfig.instance.apiBaseUrl,
      isDevelopment: FlavorConfig.isDevelopment(),
      isEncryptionEnabled: FlavorConfig.isEncryptionEnabled(),
    ));

  sl.registerLazySingleton<Dio>(() => Dio()); // Base Dio instance.

  // Logging
  sl.registerLazySingleton<Logger>(() =>
      Logger(printer: PrettyPrinter())); // For application-level logging.

  // UI Related (BLoCs/Cubits shared across features or core to the app)
  sl.registerFactory<LanguageBloc>(() => LanguageBloc()); // BLoC for managing language selection.
  sl.registerFactory<BottomNavCubit>(() => BottomNavCubit()); // Cubit for managing bottom navigation state.
  sl.registerFactory<TabCubit>(() => TabCubit());

  // --- Feature-Specific Dependency Injections ---
  // Initializes dependencies for individual features by calling their respective DI setup functions.
  // This promotes modularity and keeps the main DI file cleaner.

  auth_di.initAuthDi(sl); // Onboarding and Authentication feature
  home_di.initHomeDi(sl); // Home feature
  spin_di.initSpinDi(sl); // Spin the Wheel feature
  deal_di.initDealDi(sl); // Deals feature
  sp_di.initServiceProviderDi(sl); // Service Provider feature
  profile_di.initProfileDi(sl); // User Profile feature
  classified_ads_di.initClassifiedAdsDi(sl); // Classified Ads feature
  image_upload_di.imageUploadDi(sl); // Image Upload utility/feature
  market_place_di.initMarketPlaceDi(sl); // Marketplace Ads feature
  event_di.initEventDi(sl); // Upcoming Events feature
  coupons_di.initCouponsDi(sl); // Coupons feature
  reward_calculator.initRewardDi(sl);
  pay_di.initPayDi(sl);
  my_rewards_di.initMyRewards();
}

/// Checks if it's the first run of the application after installation
/// and clears secure storage if it is.
///
/// This is useful for ensuring a clean state, especially during development
/// or when previous sensitive data might interfere with a fresh install.
/// It uses [SharedPreferences] to store a flag (`first_run`).
Future<void> checkAndClearSecureStorageOnFirstRun() async {
  // Obtain SharedPreferences instance.
  final prefs = await SharedPreferences.getInstance();
  // Check if the 'first_run' flag is true (or not set, defaulting to true).
  final isFirstRun = prefs.getBool('first_run') ?? true;

  if (isFirstRun) {
    // Log only in debug mode for development visibility.
    if (kDebugMode) {
      print(
          'This is the first run after installation. Clearing secure storage.');
    }
    // Retrieve the use case for deleting all secure data.
    final deleteAllData = sl<DeleteAllSecureDataUseCase>();
    // Execute the use case to clear all data from FlutterSecureStorage.
    await deleteAllData();
    // Set the 'first_run' flag to false so this doesn't run again.
    await prefs.setBool('first_run', false);
    // Log completion in debug mode.
    if (kDebugMode) {
      print("Secure storage cleared and 'first_run' flag set to false.");
    }
  } else {
    // Log only in debug mode if it's not the first run.
    if (kDebugMode) {
      print('This is not the first run. No action needed.');
    }
  }
}