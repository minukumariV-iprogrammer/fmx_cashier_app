import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';

class BetterLuckDialog extends StatefulWidget {
  const BetterLuckDialog({super.key});

  @override
  State<BetterLuckDialog> createState() => _BetterLuckDialogState();
}

class _BetterLuckDialogState extends State<BetterLuckDialog> {
  late Timer _timer;
  int _countdown = 5;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
          (Timer timer) {
        if (_countdown == 0) {
          timer.cancel();
          if (mounted && context.canPop()) {
            context.pop();
          }
        } else {
          if (mounted) {
            setState(() {
              _countdown--;
            });
          }
        }
      },
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24.r),
      ),
      backgroundColor: Colors.transparent,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              Column(
                children: [
                  Container(
                    height: 75.h,
                    width: 300.w,
                    decoration: const BoxDecoration(
                        color: Colors.transparent
                    ),
                  ),
                  Container(
                    height: 150.h,
                    width: 300.w,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(20.r),topRight: Radius.circular(20.r)),
                        color: Colors.white
                    ),
                  ),
                ],
              ),
              Positioned(
                top: 75.h,
                left: 30.w,
                bottom: 0,
                child: Image.asset(
                  "assets/images/line.webp",color: Colors.grey,
                  height: 101.h,
                  width: 126.w,
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Image.asset(
                  "assets/images/empty.webp",
                  height: 150.h,
                  width: 150.w,
                ),
              ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20.r),bottomRight: Radius.circular(20.r)),
              color: Colors.white
            ),
            width: 300.w,
            height: 158.h,
            padding: EdgeInsets.only(left: 25.w,right: 25.w,top: 0.h,bottom: 16.h),
            child: Column(
              children: [
                const SizedBox(height: 24),
                Text(
                  'Better luck next time',
                  textAlign: TextAlign.center,
                  style : Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700,fontSize: 24.sp)
                ),
                const SizedBox(height: 8),
                Text(
                  "Let's play again, next week.",
                    style : Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w400,fontSize: 12.sp)
                ),
                const SizedBox(height: 16),
                Text(
                  'Redirecting in $_countdown sec...',
                    style : Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w500,fontSize: 12.sp,color: AppTheme.primaryDarkColor)
                ),
              ],
            ),
          ),
        ],
      ),
    );
}
