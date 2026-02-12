import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:in_app_update/in_app_update.dart';

import '../../../../config/flavor_config.dart';
import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/helper/global_dialog_manager.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/network/token_service.dart';
import '../../../../core/security/security_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../domain/entities/app_init_entity.dart';
import '../cubit/app_inti_cubit.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => sl<AppIntiCubit>()..getAppInitData(),
    child: const SplashPage(),
  );
}

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  bool _isDeviceCompromised = false;
  String? _compromisedMessage;

  @override
  void initState() {
    super.initState();
    _checkDeviceSecurity();
  }

  Future<void> _checkDeviceSecurity() async {
    try {
      final securityService = sl<SecurityService>();
      
      // Security service should already be initialized in main(),
      // but we check again here to be safe
      if (!securityService.isInitialized) {
        await securityService.initialize();
      }

      if (!mounted) return;

      if (securityService.isDeviceCompromised) {
        setState(() {
          _isDeviceCompromised = false;
          _compromisedMessage = securityService.getSecurityStatusMessage();
        });
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error while checking device security: $e");
      }
      // In production, fail-safe: assume compromised if check fails
      if (FlavorConfig.isProduction() || FlavorConfig.isStaging()) {
        if (mounted) {
          setState(() {
            _isDeviceCompromised = true;
            _compromisedMessage =
                'Unable to verify device security. For your protection, '
                'FaydaMX cannot run on this device.';
          });
        }
      }
    }
  }

  /// Checks if the device supports in-app updates
  /// In-app updates require Android 5.0+ (API 21+) with Google Play Services
  bool _isInAppUpdateSupported() {
    if (!Platform.isAndroid) {
      return false;
    }
    // In-app updates are supported on Android 5.0+ (API 21+)
    // But better support and reliability on Android 6.0+ (API 23+)
    // The app's minSdk is 27 (Android 8.1), so all supported devices can use in-app updates
    return true;
  }

  Future<void> _checkForInAppUpdate(AppInitEntity appInitData) async {
    if (_isDeviceCompromised) {
      // If the device is rooted/jailbroken, do not proceed with update checks or navigation
      return;
    }
    // Skip if not in production
    if (!FlavorConfig.isProduction()) {
      if (kDebugMode) {
        print("Not a production environment. Skipping update check.");
      }
      _navigateToNextScreen();
      return;
    }

    // Skip if platform doesn't support in-app updates
    if (!_isInAppUpdateSupported()) {
      if (kDebugMode) {
        print("In-app updates not supported on this platform.");
      }
      _navigateToNextScreen();
      return;
    }

    try {
      if (kDebugMode) {
        print("Production environment. Checking for in-app update...");
      }

      final updateInfo = await InAppUpdate.checkForUpdate();

      if (kDebugMode) {
        print("Update availability: ${updateInfo.updateAvailability}");
        print("Update priority: ${updateInfo.updatePriority}");
        print("Available version code: ${updateInfo.availableVersionCode}");
      }

      // Handle different update availability states
      switch (updateInfo.updateAvailability) {
        case UpdateAvailability.updateAvailable:
          await _handleUpdateAvailable(updateInfo, appInitData);
          break;

        case UpdateAvailability.updateNotAvailable:
          if (kDebugMode) {
            print("No update available.");
          }
          _navigateToNextScreen();
          break;

        case UpdateAvailability.developerTriggeredUpdateInProgress:
          if (kDebugMode) {
            print("Update already in progress.");
          }
          // Wait a bit and check again, or proceed to navigation
          await Future.delayed(const Duration(seconds: 2));
          _navigateToNextScreen();
          break;

        default:
          if (kDebugMode) {
            print("Unknown update availability: ${updateInfo.updateAvailability}");
          }
          _navigateToNextScreen();
          break;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error checking for in-app update: $e");
      }
      // On error, proceed with normal app flow
      _navigateToNextScreen();
    }
  }

  Future<void> _handleUpdateAvailable(
    AppUpdateInfo updateInfo,
    AppInitEntity appInitData,
  ) async {
    if (kDebugMode) {
      print("Update available. Status from API: ${appInitData.status}");
    }

    // Handle force update
    if (appInitData.status == 'FORCE_UPDATE') {
      try {
        if (kDebugMode) {
          print("Starting immediate update for FORCE_UPDATE...");
        }
        // Attempt immediate update - the system will handle if it's allowed
        await InAppUpdate.performImmediateUpdate();
        // Note: On Android 10+, the app may close after immediate update
        // The system will restart the app automatically after installation
        // On Android 12+, the behavior is more reliable
      } catch (e) {
        if (kDebugMode) {
          print("Error performing immediate update: $e");
          print("This may occur if immediate update is not available or on older Android versions.");
        }
        // If immediate update fails (e.g., not supported, user cancelled, etc.),
        // proceed with navigation to allow user to continue using the app
        _navigateToNextScreen();
      }
    }
    // Handle soft update
    else if (appInitData.status == 'SOFT_UPDATE') {
      try {
        if (kDebugMode) {
          print("Starting flexible update for SOFT_UPDATE...");
        }
        // Start flexible update - the system will handle if it's allowed
        final result = await InAppUpdate.startFlexibleUpdate();
        
        if (kDebugMode) {
          print("Flexible update started. Result: $result");
        }

        // For flexible updates, we can continue using the app
        // The update will be downloaded in the background
        _navigateToNextScreen();

        // Listen for update completion in the background
        _listenForFlexibleUpdateCompletion();
      } catch (e) {
        if (kDebugMode) {
          print("Error starting flexible update: $e");
          print("This may occur if flexible update is not available or on older Android versions.");
        }
        // If flexible update fails, proceed with navigation
        _navigateToNextScreen();
      }
    } else {
      // No specific update type requested, proceed normally
      _navigateToNextScreen();
    }
  }

  /// Listens for flexible update completion and completes the update
  /// This should be called after starting a flexible update
  /// The update will be applied when the app is restarted or when completeFlexibleUpdate is called
  void _listenForFlexibleUpdateCompletion() {
    // Note: For flexible updates, the system downloads the update in the background
    // The app can continue running normally. The update will be applied:
    // 1. When the app is restarted (automatic)
    // 2. Or when completeFlexibleUpdate() is called (manual)
    // 
    // For Android 10+, the system handles this more reliably
    // We can optionally check status periodically, but it's not required
    // as the system will apply the update on next app launch
    
    if (kDebugMode) {
      print("Flexible update started. Update will be applied on next app restart.");
    }
    
    // Optional: Periodically check if update is ready and complete it
    // This is useful if you want to prompt the user to restart
    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;
      InAppUpdate.checkForUpdate().then((updateInfo) {
        if (updateInfo.updateAvailability == UpdateAvailability.developerTriggeredUpdateInProgress) {
          if (kDebugMode) {
            print("Flexible update downloaded. Ready to apply on restart.");
          }
          // Optionally complete immediately, or let it apply on restart
          // InAppUpdate.completeFlexibleUpdate();
        }
      }).catchError((e) {
        if (kDebugMode) {
          print("Error checking flexible update status: $e");
        }
      });
    });
  }

  Future<void> _navigateToNextScreen() async {
    if (_isDeviceCompromised) {
      // Block navigation completely for compromised devices
      return;
    }
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    final tokenService = sl<TokenService>();
    final saveData = sl<SaveSecureDataUseCase>();
    await saveData(value: '', key: SharedPreferenceKeys.productCategoryList);
    await saveData(value: '', key: SharedPreferenceKeys.serviceCategoryList);
    final accessToken = await tokenService.getAccessToken();
    final isLoggedIn = accessToken != null && accessToken.isNotEmpty;
    if (!mounted) return;
    if (isLoggedIn) {
      context.replace(AppRoutes.appDashboard);
    } else {
      context.replace(AppRoutes.login);
    }
    
    // Check for notifications after splash screen navigation completes
    // Small delay to ensure navigation is complete and context is ready
    Future.delayed(const Duration(milliseconds: 500), () {
      GlobalDialogManager().checkNotificationsAfterSplash();
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: BlocListener<AppIntiCubit, AppIntiState>(
      listener: (context, state) {
        if (state is AppIntiSuccess) {
          if (!_isDeviceCompromised) {
            _checkForInAppUpdate(state.appInitEntity);
          }
        } else if (state is AppIntiFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to initialize app.')),
          );
          //_navigateToNextScreen();
        }
      },
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Image.asset('assets/images/splash_bg.webp', fit: BoxFit.cover),
          Image.asset('assets/images/splash_bg_two.webp'),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/logo_with_bg_white.webp',
                  width: 203.23.w,
                  height: 203.23.w,
                ),
                SizedBox(height: 10.h),
                Image.asset(
                  'assets/images/splash_fayda_mx.webp',
                  width: 203.23.w,
                ),
                SizedBox(height: 10.h),
                Text(
                  'Loyal for local',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppTheme.surfaceColor,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                SizedBox(height: 20.h),
                BlocBuilder<AppIntiCubit, AppIntiState>(
                  builder: (context, state) {
                    if (_isDeviceCompromised) {
                      return Column(
                        children: [
                          SizedBox(height: 16.h),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 24.w),
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.security_rounded,
                                  color: AppTheme.surfaceColor,
                                  size: 32.sp,
                                ),
                                SizedBox(height: 12.h),
                                Text(
                                  'Security Alert',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: AppTheme.surfaceColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  _compromisedMessage ??
                                      'For your security, this app cannot be used on a rooted or jailbroken device.',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: AppTheme.surfaceColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 16.h),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppTheme.surfaceColor,
                                      foregroundColor: AppTheme.primaryColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                      ),
                                    ),
                                    onPressed: () {
                                      SystemNavigator.pop();
                                    },
                                    child: Text(
                                      'Close App',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }

                    if (state is AppIntiLoading || state is AppIntiInitial) {
                      return const CircularProgressIndicator(color: Colors.white);
                    }
                    return SizedBox(height: 30.h);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}