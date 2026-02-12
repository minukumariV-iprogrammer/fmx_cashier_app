import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

import '../di/service_locator.dart';
import '../navigation/app_routers.dart';
import '../network/errors/dialog_service.dart';

@singleton
class DeepLinkService {
  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;

  Future<void> initialize() async {
    try {
      _linkSubscription = _appLinks.uriLinkStream.listen(
        (Uri uri) {
          _handleDeepLink(uri);
        },
        onError: (err) {
          if (kDebugMode) {
            print('Deep link error: $err');
          }
        },
      );

      final initialUri = await _appLinks.getInitialLink();
      if (initialUri != null) {
        _handleDeepLink(initialUri);
      }
    } catch (e) {
      if (kDebugMode) {
        print('Deep link initialization error: $e');
      }
    }
  }

  void _handleDeepLink(Uri uri) {
    if (kDebugMode) {
      print('Received deep link: $uri');
      print('URI path: ${uri.path}');
      print('URI host: ${uri.host}');
      print('URI scheme: ${uri.scheme}');
    }

    try {
      final path = uri.path;
      if (path.startsWith('/referral/') || (uri.host == 'link.faydamx.com' && path.startsWith('/') && path.length > 1)) {
        if (kDebugMode) {
          print('Referral link detected - handled by GoRouter');
        }
        return;
      }

      _handleDefaultLink(uri);
    } catch (e) {
      if (kDebugMode) {
        print('Error handling deep link: $e');
      }
    }
  }

  void _handleDefaultLink(Uri uri) {
    if (kDebugMode) {
      print('Handling default deep link: $uri');
    }
    final context = sl<DialogService>().navigatorKey.currentContext;
    if (context != null) {
      context.replace(AppRoutes.login);
    }
  }


  void dispose() {
    _linkSubscription?.cancel();
  }
}
