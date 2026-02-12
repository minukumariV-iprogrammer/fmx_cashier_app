import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';

class SuccessPopup extends StatefulWidget {
  final num coins;
  final VoidCallback onClose;
  final String title;
  final String message;
  final int redirectDurationInSeconds;

  const SuccessPopup({
    required this.onClose, super.key,
    this.coins = 0,
    this.title = 'Successful!',
    this.message = '',
    this.redirectDurationInSeconds = 5,
  });

  @override
  State<SuccessPopup> createState() => _SuccessPopupState();
}

class _SuccessPopupState extends State<SuccessPopup> {
  late int _counter;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _counter = widget.redirectDurationInSeconds;
    _startTimer();
  }

  void _startTimer() {

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_counter <= 1) {
        timer.cancel();
        widget.onClose();
      } else {
        if (mounted) {
          setState(() {
            _counter--;
          });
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
  Widget build(BuildContext context) => Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 6, sigmaY: 6),
            child: Container(
              color: Colors.black.withOpacity(0.2),
              width: double.infinity,
              height: double.infinity,
            ),
          ),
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
                                _buildRewardItem(
                                  context,
                                  value: widget.coins,
                                  iconPath: "assets/images/mx_coin.webp",
                                  iconHeight: 20.h,
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 37.h),
                    // Title and message text.
                    Text(
                      widget.title,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.color233038),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 16.w,right: 16.w,top: 10.h),
                      child: Text(
                        widget.message,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: AppTheme.color233038),
                      ),
                    ),
                    SizedBox(height: 52.h),
                    // The countdown text.
                    Text(
                      'Redirecting in $_counter sec...',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 12.sp,
                        color: AppTheme.color0F0258,
                      ),
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ),
          // Decorative image elements positioned on the screen.
          Positioned(
            top: -130.h,
            left: 60.w,
            bottom: 0,
            child: Image.asset(
              "assets/images/line.webp",
              color: Colors.orange,
              height: 101.h,
              width: 126.w,
            ),
          ),
          // This positioned stack shows the main image based on what was won.
          Positioned(
            top: 90.h,
            left: 0.w,
            right: 0.w,
            child: _buildCentralImage(),
          ),
        ],
      ),
    );

  /// Builds the central image based on the rewards.
  Widget _buildCentralImage() {
    final double imageHeight = 200.h;
    final double imageWidth = 200.w;

    if (widget.coins > 0) {
      return Image.asset(
        "assets/images/mx_coin_bg.webp",
        height: imageHeight,
        width: imageWidth,
      );
    }
    // Return an empty container if there are no rewards to show.
    return const SizedBox.shrink();
  }

  /// Helper method to build a consistent UI for a reward item.
  Widget _buildRewardItem(BuildContext context,
      {required num value, required String iconPath, required double iconHeight}) => Row(
      children: [
        Text(
          '$value',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 20.sp,
              color: Colors.white),
        ),
        SizedBox(width: 6.w),
        Image.asset(
          iconPath,
          height: iconHeight,
        ),
      ],
    );
}
