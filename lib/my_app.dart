import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/deep_linking/deep_link_service.dart';
import 'core/di/service_locator.dart';
import 'core/extension/app_scroll_behavior.dart';
import 'core/helper/global_dialog_manager.dart';
import 'core/navigation/app_routers.dart';
import 'core/network/network_info.dart';
import 'core/security/background_screen_protection.dart';
import 'core/theme/app_theme.dart';
import 'features/language_selection/presentation/bloc/language_bloc.dart';

final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final NetworkInfo networkInfo;
  bool _wasDisconnected = false;

  @override
  void initState() {
    super.initState();
    networkInfo = NetworkInfoImpl(Connectivity());

    sl<DeepLinkService>().initialize();
    
    // Initialize global dialog manager for transaction notifications
    GlobalDialogManager().initialize();

    networkInfo.onConnectivityChanged.listen((_) async {
      final isConnected = await networkInfo.isConnected;

      if (!isConnected) {
        _wasDisconnected = true;
        scaffoldMessengerKey.currentState?.showSnackBar(
          const SnackBar(
            content: Text('No internet connection'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        if (_wasDisconnected) {
          scaffoldMessengerKey.currentState?.showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  Icon(Icons.check, color: Colors.white, size: 20.r),
                  SizedBox(width: 2.w),
                  const Text('We are back...'),
                ],
              ),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
            ),
          );
          _wasDisconnected = false; // reset the flag
        } else {
          scaffoldMessengerKey.currentState?.hideCurrentSnackBar();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) => BlocProvider<LanguageBloc>(
      create: (_) => sl<LanguageBloc>()..add(LoadSavedLanguage()),
      child: BlocBuilder<LanguageBloc, LanguageState>(
        buildWhen: (previous, current) => current is LanguageSelected,
        builder: (context, state) {
          var locale = const Locale('en'); // default

          if (state is LanguageSelected) {
            locale = Locale(state.languageCode);
          }
          return ScreenUtilInit(
            designSize: const Size(390, 844),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) => BackgroundScreenProtection(
              child: MaterialApp.router(
                scaffoldMessengerKey: scaffoldMessengerKey,
                debugShowCheckedModeBanner: false,
                scrollBehavior: AppScrollBehavior(),
                supportedLocales: const [Locale('en'), Locale('hi')],
                locale: locale,
                theme: AppTheme.lightTheme,
                routerConfig: AppRouter.router,
              ),
            ),
          );
        },
      ),
    );
}
