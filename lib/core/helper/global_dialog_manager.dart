import 'dart:async';
import 'dart:ui' as ui;

import 'package:confetti/confetti.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/constant.dart';
import '../di/service_locator.dart';
import '../network/errors/dialog_service.dart';
import '../notification/models/notification_model.dart';
import '../notification/notification_service.dart';
import '../theme/app_theme.dart';

/// Global dialog manager singleton service
/// Shows transaction dialogs on any page using DialogService.navigatorKey
class GlobalDialogManager with WidgetsBindingObserver {
  static final GlobalDialogManager _instance = GlobalDialogManager._internal();
  factory GlobalDialogManager() => _instance;
  GlobalDialogManager._internal();

  bool _isInitialized = false;
  final Set<String> _shownMessageIds = {};
  bool _cancelTransactionDialogs = false;
  bool _isShowingDialogs = false;
  final List<NotificationModel> _pendingNotifications = [];

  bool _isSpinAndWinNotification(NotificationModel notification) {
    final hasSpinConfigId = notification.spinConfigId != null && 
                            notification.spinConfigId!.isNotEmpty;

    final dataHasSpinConfigId = notification.data['spinConfigId'] != null &&
                                notification.data['spinConfigId'].toString().isNotEmpty;
    
    return hasSpinConfigId || dataHasSpinConfigId;
  }

  void initialize() {
    if (_isInitialized) return;
    _isInitialized = true;

    if (kDebugMode) {
      print('GlobalDialogManager: Initializing');
    }

    // Listen for transaction notifications globally
    notificationNotifier.addListener(_onNotificationListChanged);

    WidgetsBinding.instance.addObserver(this);

  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      if (_isShowingDialogs) {
        return;
      }
      NotificationService().getNotifications().then((_) {
        Future.delayed(const Duration(milliseconds: 500), () {
          _checkInitialNotifications();
        });
      });
    }
  }

  void checkNotificationsAfterSplash() {
    if (kDebugMode) {
      print('GlobalDialogManager: Checking notifications after splash completion');
    }
    _checkInitialNotifications();
  }
  void _checkInitialNotifications() {
    final currentNotifications = notificationNotifier.value;

    if (kDebugMode) {
      print('GlobalDialogManager: Checking initial notifications');
      print('GlobalDialogManager: Total notifications: ${currentNotifications.length}');
      for (final n in currentNotifications) {
        print('GlobalDialogManager: Notification - type: ${n.notificationType}, coins: ${n.coins}, coupons: ${n.couponsCount}, messageId: ${n.messageId}, isShown: ${n.isShown}');
      }
    }

    final transactionNotifications = currentNotifications
        .where((n) => n.notificationType == Constant.notiTransaction)
        .where((n) => n.messageId != null && !n.isShown) // Check persisted isShown flag
        .where((n) => n.coins != null || n.couponsCount != null)
        .where((n) => !_isSpinAndWinNotification(n)) // Exclude spin-and-win notifications
        .toList();

    if (kDebugMode) {
      print('GlobalDialogManager: Transaction notifications to show: ${transactionNotifications.length}');
    }

    if (transactionNotifications.isEmpty) return;

    // Mark as shown in memory to avoid duplicates in current session
    for (final notification in transactionNotifications) {
      if (notification.messageId != null) {
        _shownMessageIds.add(notification.messageId!);
      }
    }

    // Show dialogs
    _showTransactionDialogs(transactionNotifications);
  }

  /// Called when notification list changes (new notification received)
  void _onNotificationListChanged() {
    final currentNotifications = notificationNotifier.value;

    if (kDebugMode) {
      print('GlobalDialogManager: Notification list changed, count: ${currentNotifications.length}');
    }

    // Find new transaction notifications that haven't been shown
    // Check both in-memory Set (for current session) and persisted isShown flag
    // Exclude spin-and-win notifications (they are handled by CouponsConfetti in spin_the_wheel_screen)
    final newTransactionNotifications = currentNotifications
        .where((n) => n.notificationType == Constant.notiTransaction)
        .where((n) => n.messageId != null && !n.isShown && !_shownMessageIds.contains(n.messageId))
        .where((n) => n.coins != null || n.couponsCount != null)
        .where((n) => !_isSpinAndWinNotification(n)) // Exclude spin-and-win notifications
        .toList();

    if (kDebugMode) {
      print('GlobalDialogManager: New transaction notifications: ${newTransactionNotifications.length}');
    }

    if (newTransactionNotifications.isEmpty) return;

    // Mark as shown to avoid duplicates
    for (final notification in newTransactionNotifications) {
      if (notification.messageId != null) {
        _shownMessageIds.add(notification.messageId!);
      }
    }

    // If dialogs are currently being shown, queue these for later
    if (_isShowingDialogs) {
      _pendingNotifications.addAll(newTransactionNotifications);
      return;
    }

    // Show dialogs
    _showTransactionDialogs(newTransactionNotifications);
  }

  /// Shows transaction notification dialogs one by one
  Future<void> _showTransactionDialogs(List<NotificationModel> notifications) async {
    if (notifications.isEmpty) return;

    final context = sl<DialogService>().navigatorKey.currentContext;
    if (context == null) {
      if (kDebugMode) {
        print('GlobalDialogManager: No context available, retrying in 1 second');
      }
      // Retry after a delay if context is not available
      Future.delayed(const Duration(seconds: 1), () {
        _showTransactionDialogs(notifications);
      });
      return;
    }

    // Prevent overlapping dialog sequences
    if (_isShowingDialogs) {
      _pendingNotifications.addAll(notifications);
      return;
    }

    _isShowingDialogs = true;
    _cancelTransactionDialogs = false;

    if (kDebugMode) {
      print('GlobalDialogManager: Starting to show ${notifications.length} dialogs');
    }

    final notificationService = NotificationService();
    
    for (int i = 0; i < notifications.length; i++) {
      if (_cancelTransactionDialogs) break;

      final currentContext = sl<DialogService>().navigatorKey.currentContext;
      if (currentContext == null) break;

      final notification = notifications[i];
      final isLast = i == notifications.length - 1;

      if (notification.coins != null || notification.couponsCount != null) {
        if (kDebugMode) {
          print('GlobalDialogManager: Showing dialog ${i + 1}/${notifications.length}');
        }
        
        // Mark as shown immediately when dialog is displayed (before showing)
        // This ensures bell count updates in real-time and prevents re-showing on app restart
        if (notification.messageId != null) {
          await notificationService.markNotificationAsShown(notification.messageId!);
        }
        
        await _showSingleTransactionDialog(
          context: currentContext,
          notification: notification,
          onCloseAll: () {
            _cancelTransactionDialogs = true;
            _pendingNotifications.clear();
          },
        );
      }

      if (!_cancelTransactionDialogs && !isLast) {
        await Future.delayed(const Duration(milliseconds: 300));
      }
    }

    _isShowingDialogs = false;

    // Process any pending notifications
    if (_pendingNotifications.isNotEmpty && !_cancelTransactionDialogs) {
      final pending = List<NotificationModel>.from(_pendingNotifications);
      _pendingNotifications.clear();
      _showTransactionDialogs(pending);
    }
  }

  Future<void> _showSingleTransactionDialog({
    required BuildContext context,
    required NotificationModel notification,
    required VoidCallback onCloseAll,
  }) async {
    final completer = Completer<void>();
    
    if (kDebugMode) {
      print('GlobalDialogManager: Attempting to show dialog with coins: ${notification.coins}, coupons: ${notification.couponsCount}');
    }

    try {
      // Use showGeneralDialog for more reliable dialog display
      showGeneralDialog(
        context: context,
        barrierDismissible: false,
        barrierColor: Colors.transparent,
        pageBuilder: (dialogContext, animation, secondaryAnimation) {
          // Auto-close after 3 seconds
          Future.delayed(const Duration(seconds: 3), () {
            try {
              final navigator = Navigator.of(dialogContext, rootNavigator: true);
              if (navigator.canPop()) {
                navigator.pop();
              }
            } catch (e) {
              if (kDebugMode) {
                print('GlobalDialogManager: Error closing dialog after delay: $e');
              }
            }
            if (!completer.isCompleted) completer.complete();
          });
          
          return _TransactionDialogContent(
            coins: num.parse(notification.coins ?? "0"),
            coupons: num.parse(notification.couponsCount ?? "0"),
            onClose: () {
              try {
                final navigator = Navigator.of(dialogContext, rootNavigator: true);
                if (navigator.canPop()) {
                  navigator.pop();
                }
              } catch (e) {
                if (kDebugMode) {
                  print('GlobalDialogManager: Error closing dialog on close: $e');
                }
              }
              if (!completer.isCompleted) completer.complete();
            },
            onCloseAll: () {
              try {
                final navigator = Navigator.of(dialogContext, rootNavigator: true);
                if (navigator.canPop()) {
                  navigator.pop();
                }
              } catch (e) {
                if (kDebugMode) {
                  print('GlobalDialogManager: Error closing dialog on close all: $e');
                }
              }
              onCloseAll();
              if (!completer.isCompleted) completer.complete();
            },
          );
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('GlobalDialogManager: Error showing dialog: $e');
      }
      if (!completer.isCompleted) completer.complete();
    }

    await completer.future;
  }
}

/// Transaction dialog content widget with confetti
class _TransactionDialogContent extends StatefulWidget {
  final num coins;
  final num coupons;
  final VoidCallback onClose;
  final VoidCallback onCloseAll;

  const _TransactionDialogContent({
    required this.coins,
    required this.coupons,
    required this.onClose,
    required this.onCloseAll,
  });

  @override
  State<_TransactionDialogContent> createState() => _TransactionDialogContentState();
}

class _TransactionDialogContentState extends State<_TransactionDialogContent> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    _confettiController.play();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  Path _paperConfettiPath(Size size) => Path()..addRect(const Rect.fromLTWH(0, 0, 7, 10));

  @override
  Widget build(BuildContext context) {
    final String rewardText =
    (widget.coins> 0 && widget.coupons > 0)
        ? 'You just received new gift voucher. Keep shopping'
        : 'You just received new coins. Keep shopping';
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          // Backdrop
          GestureDetector(
            onTap: widget.onClose,
            child: BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 6, sigmaY: 6),
              child: Container(
                color: Colors.black.withAlpha(76),
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
          // Dialog content
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 34.w),
            child: Center(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 188.h),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset(
                          "assets/images/coin_winner_container.webp",
                          width: 250.w,
                        ),
                        Positioned.fill(
                          left: 0.w,
                          right: 0.w,
                          bottom: 10.h,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (widget.coins > 0)
                                Row(
                                  children: [
                                    Text(
                                      '+ ${widget.coins}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 20.sp,
                                              color: Colors.white),
                                    ),
                                    SizedBox(width: 6.w),
                                    Image.asset(
                                      "assets/images/mx_coin.webp",
                                      height: 20.h,
                                    ),
                                  ],
                                ),
                              if (widget.coupons > 0)
                                Row(
                                  children: [
                                    SizedBox(width: 10.w),
                                    Text(
                                      '+ ${widget.coupons}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 20.sp,
                                              color: Colors.white),
                                    ),
                                    SizedBox(width: 6.w),
                                    Image.asset(
                                      "assets/images/fayda_coupons.webp",
                                      height: 22.h,
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 37.h),
                    Text(
                      'Congratulations!',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.color233038),
                    ),
                   Center(
                        child: Text(
                          textAlign: TextAlign.center,
                          rewardText,
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppTheme.color233038),
                        ),
                      ),
                    SizedBox(height: 52.h),
                    _CountdownText(),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ),
          // Cross icon at top right
          Positioned(
            top: MediaQuery.of(context).padding.top + 16.h,
            right: 16.w,
            child: GestureDetector(
              onTap: widget.onCloseAll,
              child: Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(40),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.close,
                  size: 24.sp,
                  color: AppTheme.color233038,
                ),
              ),
            ),
          ),
          // Decorative elements
          Positioned(
            top: -110.h,
            left: 60.w,
            bottom: 0,
            child: Image.asset(
              "assets/images/line.webp",
              color: Colors.orange,
              height: 101.h,
              width: 126.w,
            ),
          ),
          Positioned(
            top: 160.h,
            left: 0.w,
            right: 0.w,
            child: widget.coins > 0 && widget.coupons > 0
                ? Image.asset(
                    "assets/images/coin_and_coupons.webp",
                    height: 200.h,
                    width: 200.w,
                  )
                : widget.coins > 0 && widget.coupons == 0
                    ? Image.asset(
                        "assets/images/mx_coin_bg.webp",
                        height: 200.h,
                        width: 200.w,
                      )
                    : Image.asset(
                        "assets/images/coupons_win.webp",
                        height: 200.h,
                        width: 200.w,
                      ),
          ),
          // Confetti - Left side
          Align(
            alignment: Alignment.topLeft,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: true,
              numberOfParticles: 20,
              minBlastForce: 10,
              emissionFrequency: 0.20,
              gravity: 0.3,
              createParticlePath: _paperConfettiPath,
            ),
          ),
          // Confetti - Right side
          Align(
            alignment: Alignment.topRight,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: true,
              numberOfParticles: 20,
              minBlastForce: 10,
              emissionFrequency: 0.20,
              gravity: 0.3,
              createParticlePath: _paperConfettiPath,
            ),
          ),
        ],
      ),
    );
  }
}

/// Countdown text widget
class _CountdownText extends StatefulWidget {
  @override
  State<_CountdownText> createState() => _CountdownTextState();
}

class _CountdownTextState extends State<_CountdownText> {
  int _counter = 5;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_counter <= 1) {
        t.cancel();
      } else {
        if (mounted) {
          setState(() => _counter--);
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      'Redirecting in $_counter sec...',
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: 12.sp,
            color: AppTheme.color0F0258,
          ),
    );
  }
}
