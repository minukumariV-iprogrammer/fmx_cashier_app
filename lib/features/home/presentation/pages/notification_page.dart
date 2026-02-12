import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/cubit/tab_cubit.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/extension/date_extensions.dart';
import '../../../../core/helper/confetti/confetti_helper.dart' deferred as confetti_helper;
import '../../../../core/helper/confetti/coupons_confetti.dart';
import '../../../../core/notification/models/notification_model.dart';
import '../../../../core/notification/notification_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../spin_the_wheel/presentation/widgets/spin_wheel_dialog.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => sl<TabCubit>(),
    child: const NotificationPage(),
  );
}

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  final NotificationService _service = NotificationService();
  String? _highlightedMessageId;

  @override
  void initState() {
    super.initState();
    // This callback runs after the first frame is built, ensuring context is available.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Check if we arrived from a notification click with a payload
      _handleIncomingNotification();
    });
  }

  /// Checks for a messageId passed via GoRouter and sets it for highlighting.
  void _handleIncomingNotification() {
    // Ensure the widget is still mounted and context is valid.
    if (!mounted) return;

    final state = GoRouterState.of(context);
    // Exit if there's no extra data or it's not the expected Map type.
    if (state.extra is! Map<String, dynamic>) {
      return;
    }

    final data = state.extra as Map<String, dynamic>;
    final String? messageId = data['messageId'];

    if (messageId != null) {
      setState(() {
        _highlightedMessageId = messageId;
      });
    }
  }


  @override
  Widget build(BuildContext context) => ScreenWrapper(
    child: Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 10.h, left: 16.w, right: 16.w),
          child: Row(
            children: [
              IconButton(
                onPressed: () => context.pop(),
                icon: const Icon(Icons.arrow_back),
              ),
              Text(
                'Notifications',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppTheme.textBlack,
                    fontWeight: FontWeight.w500,
                    fontSize: 13.sp),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.delete_forever),
                onPressed: () async {
                  await _service.clearAllNotifications();
                  notificationNotifier.value = [];
                },
              )
            ],
          ),
        ),
        Expanded(
          child: ValueListenableBuilder<List<NotificationModel>>(
            valueListenable: notificationNotifier,
            builder: (context, allNotifications, _) {
              // Exclude shown notifications from count
             // final unshownNotifications = allNotifications.where((n) => !n.isShown).toList();
              
              final transactionCount = allNotifications
                  .where((n) =>
              n.notificationType == Constant.notiTransaction)
                  .length;
              final promotionalCount = allNotifications
                  .where(
                      (n) => n.notificationType == Constant.notiPromotion)
                  .length;

              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 16.h),
                    child: _selectTabWidget(
                        context,
                        allNotifications.length,
                        transactionCount,
                        promotionalCount),
                  ),
                  Expanded(
                    child: BlocBuilder<TabCubit, TabState>(
                      builder: (context, state) {
                        final selectedIndex =
                        (state is TabInitial) ? state.tabIndex : 0;

                        final List<NotificationModel> filteredList;
                        switch (selectedIndex) {
                          case 1:
                            filteredList = allNotifications
                                .where((n) =>
                            n.notificationType ==
                                Constant.notiTransaction)
                                .toList();
                            break;
                          case 2:
                            filteredList = allNotifications
                                .where((n) =>
                            n.notificationType ==
                                Constant.notiPromotion)
                                .toList();
                            break;
                          case 0:
                          default:
                            filteredList = allNotifications;
                            break;
                        }

                        final reversedList = filteredList.reversed.toList();

                        if (reversedList.isEmpty) {
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.only(
                                  left: 16.0.w, right: 16.0.w),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.notification_important_outlined,
                                    size: 50.r,
                                    color: AppTheme.greyText,
                                  ),
                                  SizedBox(height: 10.h),
                                  Text(
                                    "No Notifications.",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                        color: AppTheme.textBlack,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13.sp),
                                  ),
                                  SizedBox(height: 10.h),
                                  Text(
                                    "We’ll let you know when there will be something to update you.",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                        color: AppTheme.greyText,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12.sp),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        return _NotificationListView(
                          notifications: reversedList,
                          service: _service,
                          highlightedMessageId: _highlightedMessageId,
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    ),
  );
}

class _NotificationListView extends StatefulWidget {
  const _NotificationListView({
    required this.notifications,
    required this.service,
    this.highlightedMessageId,
  });

  final List<NotificationModel> notifications;
  final NotificationService service;
  final String? highlightedMessageId;

  @override
  State<_NotificationListView> createState() => _NotificationListViewState();
}

class _NotificationListViewState extends State<_NotificationListView>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _colorAnimation = ColorTween(
      begin: AppTheme.colorFFC143.withOpacity(0.1),
      end: AppTheme.colorFFC143.withOpacity(0.3),
    ).animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Widget _buildNotificationContent(BuildContext context, NotificationModel notification, bool isShown) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                maxLines: 2,
                notification.title?.capitalize() ?? 'Notification',
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(
                    color: isShown ? AppTheme.greyText : AppTheme.textBlack,
                    fontWeight: FontWeight.w600,
                    fontSize: 13.sp),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              notification.receivedTime.toString().toTimeAgo(),
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(
                  color: AppTheme.greyText,
                  fontWeight: FontWeight.w500,
                  fontSize: 12.sp),
            ),
          ],
        ),
        SizedBox(height: 3.h),
        Text(
          notification.body?.capitalize() ?? 'No Body',
          style: Theme.of(context)
              .textTheme
              .labelSmall
              ?.copyWith(
              color: isShown ? AppTheme.greyText.withOpacity(0.7) : AppTheme.greyText,
              fontWeight: FontWeight.w400,
              fontSize: 12.sp),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 3.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              notification.receivedTime.toString().toFullDateTime(),
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(
                  color: isShown ? AppTheme.greyText.withOpacity(0.7) : AppTheme.greyText,
                  fontWeight: FontWeight.w500,
                  fontSize: 12.sp),
            ),
          ],
        ),
      ],
    );

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(
      left: 16.w,
      right: 16.w,
    ),
    child: ListView.separated(
      itemCount: widget.notifications.length,
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        final notification = widget.notifications[index];
        final bool isHighlighted = notification.messageId == widget.highlightedMessageId;

        if (kDebugMode) {
          print("notificationData: ${notification.data.toString()}");
          print("notificationBody: ${notification.body.toString()}");
          print("notificationTitle: ${notification.title.toString()}");
        }

        return Dismissible(
          key: ValueKey(notification.messageId ?? UniqueKey()),

          background: Container(
            color: Colors.redAccent,
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            alignment: Alignment.centerLeft,
            child: const Icon(Icons.delete_sweep, color: Colors.white),
          ),

          secondaryBackground: Container(
            color: Colors.redAccent,
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            alignment: Alignment.centerRight,
            child: const Icon(Icons.delete_sweep, color: Colors.white),
          ),

          onDismissed: (direction) async {
            if (notification.messageId != null) {
              await widget.service.deleteNotificationById(notification.messageId!);
              if (context.mounted) {
                ToastUtils.showSuccessToast(message: "Notification Deleted");
              }
            }
          },

          child: FutureBuilder<String?>(
            future: notification.notificationType == Constant.notiSpin && 
                    notification.spinConfigId != null && 
                    notification.spinConfigId!.isNotEmpty
                ? sl<ReadSecureDataUseCase>()(
                    key: SharedPreferenceKeys.spinPlayed(notification.spinConfigId!),
                  )
                : Future.value(null),
            builder: (context, snapshot) {
              // Check if spin has been played for spin notifications
              final isSpinPlayed = snapshot.data == 'true';
              
              // Notification is non-clickable if already shown OR if spin has been played
              final isNonClickable = notification.isShown || isSpinPlayed;
              
              return InkWell(
                onTap: isNonClickable ? null : () async {
                  late OverlayEntry entry;
                  if (notification.notificationType == Constant.notiSpin) {
                    // Check again if spin has been played (in case it was played just now)
                    final readData = sl<ReadSecureDataUseCase>();
                    final spinConfigId = notification.spinConfigId ?? "";
                    if (spinConfigId.isNotEmpty) {
                      final spinPlayedValue = await readData(
                        key: SharedPreferenceKeys.spinPlayed(spinConfigId),
                      );
                      if (spinPlayedValue == 'true') {
                        // Spin already played, mark notification as shown and return
                        if (notification.messageId != null) {
                          await widget.service.markNotificationAsShown(notification.messageId!);
                        }
                        if (context.mounted) {
                          ToastUtils.showToast(message: "You have already played this spin");
                        }
                        return;
                      }
                    }
                    
                    final saveData = sl<SaveSecureDataUseCase>();
                    await saveData(
                        key: SharedPreferenceKeys.spinConfigId,
                        value: spinConfigId);
                    await saveData(
                        key: SharedPreferenceKeys.userDefaultCityId,
                        value: notification.defaultCityId ?? "");

                    if (notification.messageId != null) {
                      // Mark as shown instead of deleting
                      await widget.service.markNotificationAsShown(notification.messageId!);
                    }

                    if (context.mounted) {
                      context.pop();
                      showDialog(
                          context: context,
                          builder: (BuildContext context) =>
                          const SpinWheelDialog());
                    }
                  } else if(notification.notificationType == Constant.notiTransaction){
                    await confetti_helper.loadLibrary();
                    if(notification.coins != null || notification.couponsCount != null){
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        entry =  confetti_helper.ConfettiBaseScreen.showRewardDialog(
                            context: context, screen: CouponsConfetti(
                          coins: num.parse(notification.coins ?? "0"),
                          coupons : num.parse(notification.couponsCount ?? "0"),
                          onClose: () async {
                            entry.remove();
                            if(context.mounted){
                              if (notification.messageId != null) {
                                // Mark as shown instead of deleting
                                await widget.service.markNotificationAsShown(notification.messageId!);
                                // This pop is for when a user clicks an item in the list.
                                // It is different from the initState logic.
                                context.pop();
                              }
                            }
                          },));
                      });
                    }
                  } else if(notification.notificationType == Constant.notiPromotion){
                    if (notification.messageId != null) {
                      await widget.service.markNotificationAsShown(notification.messageId!);
                    }
                  }
                },
                child: isHighlighted
                    ? AnimatedBuilder(
                  animation: _colorAnimation,
                  builder: (context, child) => Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                      decoration: BoxDecoration(
                        color: _colorAnimation.value,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: child,
                    ),
                  child: _buildNotificationContent(context, notification, isNonClickable),
                )
                    : Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  decoration: BoxDecoration(
                    color: isNonClickable 
                        ? AppTheme.greyText.withOpacity(0.1)
                        : Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: _buildNotificationContent(context, notification, isNonClickable),
                ),
              );
            },
          ),
        );
      },
      separatorBuilder: (BuildContext context, int index) => Column(
        children: [
          SizedBox(height: 10.h),
          DottedLine(
              color: Colors.grey.withAlpha(51), height: 1.h, width: 6.w),
        ],
      ),
    ),
  );
}

Widget _selectTabWidget(
    BuildContext context, num allCount, num transactionCount, num promotionalCount) {
  final tabTitles = <String>[
    "All($allCount)",
    "Transactions($transactionCount)",
    "Promotional($promotionalCount)"
  ];
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 16.w),
    width: double.infinity,
    child: BlocBuilder<TabCubit, TabState>(
      builder: (context, state) {
        final selectedIndex = (state is TabInitial) ? state.tabIndex : 0;
        return Column(
          children: [
            Row(
              children: List.generate(tabTitles.length, (index) {
                final isSelected = selectedIndex == index;
                return Expanded(
                  child: InkWell(
                    onTap: () {
                      context.read<TabCubit>().changeTab(index);
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 4.h),
                            child: Text(
                              tabTitles[index],
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium
                                  ?.copyWith(
                                color: isSelected
                                    ? AppTheme.primaryColor
                                    : AppTheme.textPrimaryColor,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Container(
                            height: 3.h,
                            margin: EdgeInsets.symmetric(horizontal: 4.w),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppTheme.primaryColor
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
            Container(
              height: 1.h,
              width: double.infinity,
              color: AppTheme.greyText.withAlpha(128),
            ),
          ],
        );
      },
    ),
  );
}

class DottedLine extends StatelessWidget {
  final double height;
  final Color color;
  final double width;

  const DottedLine({super.key, this.height = 1, this.color = Colors.black, this.width = 5});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (BuildContext context, BoxConstraints constraints) {
      final boxWidth = constraints.constrainWidth();
      final dashWidth = width;
      final dashHeight = height;
      final dashCount = (boxWidth / (2 * dashWidth)).floor();
      return Flex(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        direction: Axis.horizontal,
        children: List.generate(dashCount, (_) => SizedBox(
          width: dashWidth,
          height: dashHeight,
          child: DecoratedBox(
            decoration: BoxDecoration(color: color),
          ),
        )),
      );
    },
  );
}