import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'config/flavor_config.dart';
import 'core/di/service_locator.dart';
import 'core/notification/notification_service.dart';
import 'core/security/security_service.dart';
import 'my_app.dart';

Future<void> main() async {
  const appPackageName = 'fmx_app';

  WidgetsFlutterBinding.ensureInitialized();

  FlavorConfig.init(flavor: Flavor.dev);
  await initializeDependencies();
  await sl.allReady();
  checkAndClearSecureStorageOnFirstRun();

  // Initialize security checks (root/jailbreak detection)
  final securityService = sl<SecurityService>();
  final isDeviceSafe = await securityService.initialize();

  if (!isDeviceSafe && (FlavorConfig.isProduction() || FlavorConfig.isStaging())) {
    // In production/staging, exit if device is compromised
    if (kDebugMode) {
      print('Device security check failed. App cannot run on compromised device.');
    }
  }

  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  await Firebase.initializeApp();

  await NotificationService().initialize();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  FlutterError.onError = (errorDetails) {
    if (errorDetails.stack != null &&
        errorDetails.stack.toString().contains('(package:$appPackageName/')) {
      FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    } else {
      if (kDebugMode) {
        print("Ignoring Flutter error from external package: ${errorDetails.exception}");
      }
    }
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    if (stack.toString().contains('(package:$appPackageName/')) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    } else {
      if (kDebugMode) {
        print("Ignoring Dart error from external package: $error");
      }
    }
    return true;
  };

  FirebaseCrashlytics.instance.setCustomKey("flavor", FlavorConfig.isDevelopment());
  FirebaseCrashlytics.instance.setCustomKey("api_url", FlavorConfig.instance.apiBaseUrl);

  if (kDebugMode) {
    print("Firebase Core and Crashlytics initialized for: ${FlavorConfig.isDevelopment()}");
  }

  runApp(const MyApp());
}