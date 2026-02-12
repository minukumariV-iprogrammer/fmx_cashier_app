import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../theme/app_theme.dart';
import '../../utils/asset_utils.dart';
import 'confetti_helper.dart';

class BetterLuckNextTimeDialog extends ConfettiBaseScreen {
  const BetterLuckNextTimeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    var counter = 5;
    Timer? timer;
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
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
                    SizedBox(height: 240.h),
                    Text(
                      'Better luck next\n time',
                      textAlign: TextAlign.center,
                      style: Theme
                          .of(context)
                          .textTheme
                          .labelMedium
                          ?.copyWith(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.color000D25
                      ),
                    ),
                    SizedBox(height: 4.h,),
                    Text(
                      'Let’s play again, next week.',
                      style: Theme
                          .of(context)
                          .textTheme
                          .labelMedium
                          ?.copyWith(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppTheme.color000D25
                      ),
                    ),
                    SizedBox(height: 15.h),
                    StatefulBuilder(
                      builder: (context, setState) {

                        void startTimer(StateSetter setLocal) {
                          timer = Timer.periodic(const Duration(seconds: 1), (t) {
                            if (counter <= 1) {
                              t.cancel();
                            } else {
                              counter--;
                              if (context.mounted) {
                                setLocal(() {}); // Safe setState
                              }
                            }
                          });
                        }
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (timer == null || !timer!.isActive) {
                            startTimer(setState);
                          }
                        });

                        return Text(
                          'Redirecting in $counter sec...',
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                              color: AppTheme.color0F0258),
                        );
                      },
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: -90.h,
            left: 70.w,
            bottom: 0,
            child: Image.asset(
              "assets/images/line.webp", color: Colors.grey,
              height: 101.h,
              width: 126.w,
            ),
          ),
          Positioned(
            top: 180.h,
            left: 0.w,
            right: 0.w,
            child: Image.asset(
              AppAssets.empty,
              height: 200.h,
              width: 200.w,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void onConfettiClose(BuildContext context) {}

  @override
  bool get isShowConfetti => false;
  @override
  bool get isShowCoin => false;
}
