import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import ScreenUtil
import 'package:go_router/go_router.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../data/datasource/onboarding_info.dart'; // Ensure this path is correct

const Duration _kPageDisplayDuration = Duration(seconds: 5);
const Duration _kTimerTickDuration = Duration(milliseconds: 50);
const double _kSwipeVelocityThreshold = 200.0;

class OnboardingScreen extends StatefulWidget {
  final int pageIndex;

  const OnboardingScreen({required this.pageIndex, super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late Timer _timer;
  double _currentPageProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _startPageTimer();
  }

  @override
  void didUpdateWidget(covariant OnboardingScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.pageIndex != oldWidget.pageIndex) {
      if (_timer.isActive) {
        _timer.cancel();
      }
      _startPageTimer();
    }
  }

  void _startPageTimer() {
    _currentPageProgress = 0.0;
    _timer = Timer.periodic(_kTimerTickDuration, (timerInstance) {
      if (!mounted) {
        timerInstance.cancel();
        return;
      }
      setState(() {
        _currentPageProgress +=
            _kTimerTickDuration.inMilliseconds / _kPageDisplayDuration.inMilliseconds;
        if (_currentPageProgress >= 1.0) {
          timerInstance.cancel();
          _navigateToNextPage(autoNavigated: true);
        }
      });
    });
  }

  void _navigateToPreviousPage() {
    if (!mounted) return;
    if (_timer.isActive) {
      _timer.cancel();
    }
    if (widget.pageIndex > 0) {
      context.go('/onboarding/${widget.pageIndex - 1}');
    }
  }

  void _navigateToNextPage({bool autoNavigated = false}) {
    if (!mounted) return;
    if (_timer.isActive) {
      _timer.cancel();
    }

    final isLastPage = widget.pageIndex == onboardingPages.length - 1;
    if (isLastPage) {
      context.go(AppRoutes.appDashboard);
    } else {
      context.go('/onboarding/${widget.pageIndex + 1}');
    }
  }

  @override
  void dispose() {
    if (_timer.isActive) {
      _timer.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pageInfo = onboardingPages[widget.pageIndex];

    final Widget bottomButtonRow = Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: 30.w,
            vertical: 16.24.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(height: 16.24.h),
              Text(
                pageInfo.title,
                textAlign: TextAlign.start,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 24.sp,
                  color: AppTheme.textPrimaryColor,
                ),
              ),
              SizedBox(height: 12.18.h),
              Text(
                pageInfo.description,
                textAlign: TextAlign.start,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 15.sp,
                  color: AppTheme.textOnSecondaryColor,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 30.w,
            vertical: 16.24.h,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              TextButton(
                onPressed: () {
                  if(_timer.isActive) _timer.cancel();
                  context.go(AppRoutes.appDashboard);
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                      horizontal: 15.w,
                      vertical: 12.18.h),
                ),
                child: Text(
                  'Skip',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 16.sp,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: _navigateToNextPage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  shape: const CircleBorder(),
                  padding: EdgeInsets.all(15.w), // Static value (375 * 0.04)
                ),
                child: Icon(Icons.arrow_forward_ios,
                    color: Colors.white,
                    size: 22.5.w),
              ),
            ],
          ),
        ),
      ],
    );

    return  ScreenWrapper(
      child: GestureDetector(
        onHorizontalDragEnd: (details) {
          if (details.primaryVelocity == null) return;
          if (details.primaryVelocity! < -_kSwipeVelocityThreshold) {
            _navigateToNextPage();
          } else if (details.primaryVelocity! > _kSwipeVelocityThreshold) {
            _navigateToPreviousPage();
          }
        },
        child: Column(
          children: <Widget>[
            SizedBox(height: 16.24.h),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: 28.125.w,
                  vertical: 8.12.h),
              child: Row(
                children: List.generate(onboardingPages.length, (index) {
                  double progressValue;
                  const barProgressColor = AppTheme.primaryColor;
                  final barBackgroundColor = AppTheme.primaryColor.withValues(alpha: 0.2);
      
                  if (index < widget.pageIndex) {
                    progressValue = 1.0;
                  } else if (index == widget.pageIndex) {
                    progressValue = _currentPageProgress;
                  } else {
                    progressValue = 0.0;
                  }
      
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: index == onboardingPages.length - 1 ? 0 : 5.625.w),
                      child: LinearProgressIndicator(
                        value: progressValue,
                        backgroundColor: barBackgroundColor,
                        valueColor: const AlwaysStoppedAnimation<Color>(barProgressColor),
                        minHeight: 5.h,
                        borderRadius: BorderRadius.circular(2.5.r),
                      ),
                    ),
                  );
                }),
              ),
            ),
            Expanded(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 37.5.w,
                    vertical: 16.24.h,
                  ),
                  child: Image.asset(
                    pageInfo.imageAsset,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Center(
                        child: Text(
                          'Image not found.\nPlease check path: ${pageInfo.imageAsset}',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppTheme.textOnSecondaryColor.withValues(alpha: 0.7),
                            fontSize: 12.sp,
                          ),
                        ),
                      ),
                  ),
                ),
              ),
            ),
            bottomButtonRow,
          ],
        ),
      ),
    );
  }
}