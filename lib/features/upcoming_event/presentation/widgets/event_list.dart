import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import 'dart:math';

import 'package:flutter/foundation.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/handle_api_call.dart';
import '../../../../core/notification/notification_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/utils/dialog_utils.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../spin_the_wheel/data/models/spin_response_model.dart';
import '../../../spin_the_wheel/presentation/screens/spin_the_wheel_screen.dart';
import '../../domain/entities/event_entity.dart';

class EventList extends StatelessWidget {
  final EventEntity event;

  const EventList({required this.event, super.key,
  });

  @override
  Widget build(BuildContext context) => Padding(
      padding: EdgeInsets.only(top: 10.h),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppTheme.grey
          ),
          borderRadius: BorderRadius.circular(10.r),
        ),
        width: 327.w,
        child: Column(
          children: [
            _ImageCarousel(imageUrls: event.imageBanners),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    (event.isWinner == true) ? Colors.deepOrangeAccent.withAlpha(50) : AppTheme.colorFFFFE7,
                    (event.isWinner == true) ? AppTheme.colorFFFFF6 : AppTheme.colorFFFFE7,
                    //(event.isWinner == true && event.winnings != null) ? AppTheme.colorFFFFF6 : AppTheme.colorFFFFE7,
                    (event.isWinner == true) ? Colors.deepOrangeAccent.withAlpha(50) : AppTheme.colorFFFFE7,
                  ],
                  transform: const GradientRotation(40)
                ),
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10.r),
                    bottomRight: Radius.circular(10.r)),
              ),
              child: Column(
                children: [
                  SizedBox(height: 6.h),
                  _EventDetails(event: event),
                  SizedBox(height: 6.h),
                  _buildFooter(event),
                ],
              ),
            ),
          ],
        ),
      ),
    );

  Widget _buildFooter(EventEntity event) {
    if(event.type == "spin"){
      return const SizedBox.shrink();
    }
    if (event.isWinner == true) {
      return _FooterForWinnerActions(winnings: "",event: event);
    }

    if (event.eligibleCoupons != null) {
      return _FooterForEligibleActions(couponCount: event.eligibleCoupons!, startDatetime: event.startDatetime!, endDatetime: event.endDatetime!,);
    }else {
      return _FooterForEligibleActions(couponCount: 0, startDatetime: event.startDatetime!, endDatetime: event.endDatetime!,);
    }
  }
}

class _ImageCarousel extends StatefulWidget {
  final List<String> imageUrls;
  const _ImageCarousel({required this.imageUrls});

  @override
  State<_ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<_ImageCarousel> with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  late AnimationController _animationController;
  int _currentPage = 0;

  final Duration _storyDuration = const Duration(seconds: 5);

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(vsync: this, duration: _storyDuration);

    if (widget.imageUrls.isNotEmpty) {
      _animationController.forward();
    }

    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _animationController.reset();
        if (_currentPage < widget.imageUrls.length - 1) {
          _pageController.nextPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        } else {
          _pageController.animateToPage(
            0,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
    _animationController.reset();
    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.imageUrls.isEmpty) {
      return SizedBox(
          height: 173.h,
          child: Center(child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.r),
              topRight: Radius.circular(10.r),
            ),
            child: Image.asset(
              AppAssets.noImage,
              height: 173.h,
              fit: BoxFit.cover,
            ),
          ))
      );
    }

    return Stack(
      children: [
        SizedBox(
          height: 173.h,
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.r),
              topRight: Radius.circular(10.r),
            ),
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.imageUrls.length,
              onPageChanged: _onPageChanged,
              itemBuilder: (context, index) => widget.imageUrls[index].contains("images/")
                    ?  Image.asset(
                  widget.imageUrls[index],
                  fit: BoxFit.cover,
                )
                    : Image.network(
                  ApiConstants.s3BucketPathWithoutSlash + widget.imageUrls[index],
                  fit: BoxFit.cover,
                ),
            ),
          ),
        ),
        if (widget.imageUrls.length > 1)
          Positioned(
              bottom: 5.h,
              left: 0,
              right: 0,
              child: _buildStoryProgressBars()),
      ],
    );
  }

  Widget _buildStoryProgressBars() => Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Row(
        children: List.generate(widget.imageUrls.length, (index) => Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 2.w),
              child: Stack(
                children: [
                  Container(
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: AppTheme.white.withValues(alpha:0.5),
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                  AnimatedBuilder(
                    animation: _animationController,
                    builder: (context, child) {
                      var progressValue = 0.0;
                      if (index < _currentPage) {
                        progressValue = 1.0;
                      } else if (index == _currentPage) {
                        progressValue = _animationController.value;
                      }

                      return FractionallySizedBox(
                        widthFactor: progressValue,
                        child: Container(
                          height: 4.h,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor,
                            borderRadius: BorderRadius.circular(2.r),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          )),
      ),
    );
}

class _EventDetails extends StatefulWidget {
  final EventEntity event;
  const _EventDetails({required this.event});

  @override
  State<_EventDetails> createState() => _EventDetailsState();
}

class _EventDetailsState extends State<_EventDetails> with WidgetsBindingObserver {
  bool _hasPlayedSpin = false;
  bool _isLoading = true;
  String _calculatedStatus = "Inactive";
  late final ValueNotifier<int> _refreshNotifier;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Listen to the refresh notifier to re-check spin status when events list refreshes
    _refreshNotifier = sl<ValueNotifier<int>>(instanceName: Constant.cityChangeNotifier);
    _refreshNotifier.addListener(_onRefreshNotifierChanged);
    // Calculate status first, then check played status
    _calculateSpinStatus().then((_) {
      if (mounted) {
        _checkSpinPlayedStatus();
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _refreshNotifier.removeListener(_onRefreshNotifierChanged);
    super.dispose();
  }

  void _onRefreshNotifierChanged() {
    if (widget.event.type == 'spin') {
      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) {
          // Recalculate status first, then check played status
          _calculateSpinStatus().then((_) {
            if (mounted) {
              _checkSpinPlayedStatus();
            }
          });
        }
      });
    }
  }

  @override
  void didUpdateWidget(_EventDetails oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.event.type == 'spin') {
      _calculateSpinStatus().then((_) {
        if (mounted) {
          _checkSpinPlayedStatus();
        }
      });
    } else if (oldWidget.event.id != widget.event.id || 
        oldWidget.event.isPlayed != widget.event.isPlayed) {
      _checkSpinPlayedStatus();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Re-check spin status when app comes to foreground
    if (state == AppLifecycleState.resumed && widget.event.type == 'spin') {
      // Recalculate status first, then check played status
      _calculateSpinStatus().then((_) {
        if (mounted) {
          _checkSpinPlayedStatus();
        }
      });
    }
  }

  Future<void> _checkSpinPlayedStatus() async {
    if (widget.event.type == 'spin' && _calculatedStatus == 'live') {
      final readData = sl<ReadSecureDataUseCase>();
      await Future.delayed(const Duration(milliseconds: 100));
      final value = await readData(
        key: SharedPreferenceKeys.spinPlayed(widget.event.id),
      );
      
      // Double-check if value is null or empty (might be a timing issue)
      if (value != 'true') {
        // Retry once after a short delay
        await Future.delayed(const Duration(milliseconds: 200));
        final retryValue = await readData(
          key: SharedPreferenceKeys.spinPlayed(widget.event.id),
        );
        if (mounted) {
          setState(() {
            _hasPlayedSpin = retryValue == 'true';
            _isLoading = false;
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _hasPlayedSpin = true;
            _isLoading = false;
          });
        }
      }
    } else if (widget.event.type == 'spin') {
      // For spin events that are not live, still check but set to false
      if (mounted) {
        setState(() {
          _hasPlayedSpin = false;
          _isLoading = false;
        });
      }
    } else {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  /// Marks the spin notification as shown if the spin has been played
  Future<void> _markSpinNotificationAsShown(String spinConfigId) async {
    try {
      final readData = sl<ReadSecureDataUseCase>();
      final spinPlayedValue = await readData(
        key: SharedPreferenceKeys.spinPlayed(spinConfigId),
      );
      
      // If spin has been played, find and mark the corresponding notification
      if (spinPlayedValue == 'true') {
        final notificationService = NotificationService();
        final notifications = notificationNotifier.value;
        
        // Find notification with matching spinConfigId
        for (final notification in notifications) {
          if (notification.notificationType == 'spin' && 
              notification.spinConfigId == spinConfigId &&
              notification.messageId != null) {
            // Mark notification as shown
            await notificationService.markNotificationAsShown(notification.messageId!);
            break; // Only mark the first matching notification
          }
        }
      }
    } catch (e) {
      // Silently handle errors
      if (kDebugMode) {
        print('Error marking spin notification as shown: $e');
      }
    }
  }

  Future<void> _calculateSpinStatus() async {
    if (widget.event.type == 'spin' && widget.event.status == 'live') {
      try {
        final apiService = sl<ApiService>();
        final response = await handleApiCall(apiService.getSpinTheWheel(widget.event.id));
        
        if (mounted) {
          var calculatedStatus = "Inactive";
          if (widget.event.status == "live" && response.data != null) {
            final totalBudget = response.data?.totalBudget ?? 0.0;
            final usedBudget = response.data?.usedBudget ?? 0.0;
            final remainingBudget = totalBudget - usedBudget;
            final wheelItems = response.data?.wheelItems ?? [];
            if (wheelItems.isNotEmpty) {
              final maxItemValue = wheelItems
                  .map((item) => item.value ?? 0.0)
                  .reduce(max);
              
              if (remainingBudget >= maxItemValue) {
                calculatedStatus = "live";
              }
            }
          }
          
          setState(() {
            _calculatedStatus = calculatedStatus;
          });
        }
      } catch (e) {
        if (mounted) {
          setState(() {
            _calculatedStatus = "Inactive";
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    String getStatusText(String status) {
      switch (status) {
        case "live":
          return "Live";
        case "upcoming":
          return "Upcoming";
        case "draw_awaiting":
          return "Draw Awaiting";
        case "completed":
          return "Completed";
        default:
          return "Unknown";
      }
    }

    Color getStatusBgColor(String? status) {
      switch (status) {
        case "live":
          return AppTheme.color00A76F;
        case "upcoming":
          return AppTheme.color00B8D9;
        case "draw_awaiting":
          return AppTheme.colorffd666;
        case "completed":
          return AppTheme.color1C252E;
        default:
          return Colors.grey.shade300;
      }
    }
    Color getStatusTextColor(String? status) {
      switch (status) {
        case "draw_awaiting":
          return AppTheme.color1C252E; // dark text
        default:
          return AppTheme.white; // all others
      }
    }


    final textTheme = Theme.of(context).textTheme;
    final event = widget.event;

    // Show Play Now only if: spin type, calculated live status, not played yet (both API flag and local storage check)
    final showPlayNow = event.type == 'spin' && 
                        _calculatedStatus == 'live' && 
                        event.isPlayed != true && 
                        !_hasPlayedSpin && 
                        !_isLoading;

    return Column(
      children: [
        Container(
          margin: EdgeInsets.symmetric(vertical: 6.h),
          padding: EdgeInsets.symmetric(vertical: 0.5.h, horizontal: 4.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color: AppTheme.colorEA3C69,
          ),
          child: Text(
            event.title.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.labelMedium?.copyWith(
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: AppTheme.white,
            ),
          ),
        ),
        // Status badge centered below title
        Visibility(
          visible:
              event.status == "live" ||
              event.status == "upcoming" ||
              event.status == "draw_awaiting",
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 4.h),
            child: Center(
              child: Container(
                height: 24,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: getStatusBgColor(event.status),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: getStatusTextColor(event.status),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      getStatusText(event.status!),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: getStatusTextColor(event.status),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            event.description.capitalize(),
            style: textTheme.labelSmall?.copyWith(
              color: AppTheme.greyText,
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        SizedBox(height: 4.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              DateFormat('dd MMM yyyy').format(event.eventDate),
              style: textTheme.titleSmall!.copyWith(
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6.w),
              child: Container(color: Colors.grey, width: 1.w, height: 10.h),
            ),
            Text(
              DateFormat('hh:mm a').format(event.eventDate),
              style: textTheme.titleSmall!.copyWith(
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        Visibility(
          visible: event.type != "spin",
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                event.prize,
                style: textTheme.labelSmall?.copyWith(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Visibility(
                  visible: event.prize.isNotEmpty,
                  child: SizedBox(width: 8.w)),
              Visibility(
                  visible: event.prize.isNotEmpty,
                  child: Icon(Icons.circle, size: 5.h, color: AppTheme.greyText)),
              SizedBox(width: 8.w),
              Image.asset(
                'assets/images/person_icon.webp',
                height: 14.h,
                width: 14.h,
                color: Colors.black,
              ),
              SizedBox(width: 3.w),
              Text(
                "${event.winnerCount} Winners",
                style: textTheme.labelSmall?.copyWith(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Visibility(
          visible: showPlayNow,
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 4.h, 8.w, 6.h),
            child: Column(
              children: [
                Divider(color: Colors.grey.shade300, thickness: 1.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                      InkWell(
                        onTap: () async {
                          final saveData = sl<SaveSecureDataUseCase>();
                          final readData = sl<ReadSecureDataUseCase>();
                          
                          // Save spin config ID for GetWheelConfig use case
                          await saveData(
                            key: SharedPreferenceKeys.spinConfigId,
                            value: event.id,
                          );
                          
                          // Save current user city as default city for x-tenant-id header
                          final userCityId = await readData(key: SharedPreferenceKeys.userCityId);
                          await saveData(
                            key: SharedPreferenceKeys.userDefaultCityId,
                            value: userCityId ?? '',
                          );
                          
                          if (!context.mounted) return;
                          
                          // Show the spin wheel in a dialog
                          await DialogUtils.showCustomBlurredDialog<String>(
                            context: context,
                            contentWidget: const SpinTheWheelDialogContent(),
                          );

                          if (mounted) {
                            await Future.delayed(const Duration(milliseconds: 300));
                            await _checkSpinPlayedStatus();
                            await _markSpinNotificationAsShown(event.id);
                            if (mounted) {
                              setState(() {});
                            }
                          }
                        },
                      child: Row(
                        children: [
                          Text(
                            "Play Now",
                            style: textTheme.labelMedium?.copyWith(
                              color: AppTheme.primaryColor,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Image.asset(
                            'assets/images/right_arrow.webp',
                            height: 18.h,
                            width: 18.w,
                            color: AppTheme.primaryColor,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 20.w,)
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _FooterForEligibleActions extends StatelessWidget {
  final num couponCount;
  final DateTime startDatetime;
  final DateTime endDatetime;

  const _FooterForEligibleActions({
    required this.couponCount,
    required this.startDatetime,
    required this.endDatetime,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0, 8.w, 6.h),
      child: Column(
        children: [
          Divider(color: const Color(0xFFE0E0E0), thickness: 1.h),
          Row(
            children: [
              Image.asset(
                'assets/images/special_coupons.webp', // Generic asset
                height: 24.h,
                width: 25.w,
              ),
              SizedBox(width: 3.w),
              Text(
                "Eligible Coupons: ",
                style: textTheme.labelMedium?.copyWith(
                  color: AppTheme.color525A63,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '$couponCount',
                style: textTheme.labelLarge?.copyWith(
                  color: AppTheme.black,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Divider(color: const Color(0xFFE0E0E0), thickness: 1.h),
          Row(
            children: [
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Coupon Start: ',
                        style: textTheme.titleSmall!.copyWith(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      TextSpan(
                        text: DateFormat('dd MMM yyyy').format(startDatetime),
                        style: textTheme.titleSmall!.copyWith(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Coupon End: ',
                        style: textTheme.titleSmall!.copyWith(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      TextSpan(
                        text: DateFormat('dd MMM yyyy').format(endDatetime),
                        style: textTheme.titleSmall!.copyWith(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FooterForWinnerActions extends StatelessWidget {
  final String winnings;
  final EventEntity event;
  const _FooterForWinnerActions({required this.winnings, required this.event});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 6.h, 8.w, 6.h),
      child: Column(
        children: [
          Divider(color: Colors.grey.shade300, thickness: 1.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Text(
              //   winnings,
              //   style: textTheme.labelMedium?.copyWith(
              //     color: AppTheme.primaryColor,
              //     fontSize: 10.sp,
              //     fontWeight: FontWeight.w500,
              //   ),
              // ),
              InkWell(
                onTap: () => context.push(AppRoutes.winnerScreen, extra: {
                  'eventName': event.title,
                  'eventId': event.id,
                  'eventDate' : event.eventDate,
                  'eventPrize' : event.prize,
                  'eventWinners' : event.winnerCount,
                  'eventImage' : event.imageBanners.isNotEmpty ? event.imageBanners[0] : AppAssets.noImage
                }),
                child: Row(
                  children: [
                    Text(
                      "See winner list",
                      style: textTheme.labelMedium?.copyWith(
                        color: AppTheme.primaryColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Image.asset(
                      'assets/images/right_arrow.webp', // Generic asset
                      height: 18.h,
                      width: 18.w,
                      color: AppTheme.primaryColor,
                    ),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
