import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';

class FailedPopup extends StatefulWidget {
  final VoidCallback onClose;
  final String title;
  final String message;
  final int redirectDurationInSeconds;

  const FailedPopup({
    required this.onClose, super.key,
    this.title = 'Transaction Failed',
    this.message = '',
    this.redirectDurationInSeconds = 5,
  });

  @override
  State<FailedPopup> createState() => _FailedPopupState();
}

class _FailedPopupState extends State<FailedPopup> {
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
                    Text(
                      'Try again after sometime',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 12.sp,
                        color: AppTheme.color0F0258,
                      ),
                    ),
                    SizedBox(height: 20.h),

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
            top: -110.h,
            left: 60.w,
            bottom: 0,
            child: Image.asset(
              "assets/images/line.webp",
              color: Colors.grey,
              height: 101.h,
              width: 126.w,
            ),
          ),
          Positioned(
            top: 140.h,
            left: 0.w,
            right: 0.w,
            child: _buildCentralImage(),
          ),
        ],
      ),
    );

  Widget _buildCentralImage() {
    final imageHeight = 200.h;
    final imageWidth = 200.w;
      return Image.asset(
        AppAssets.empty,
        height: imageHeight,
        width: imageWidth,
      );
  }

}
