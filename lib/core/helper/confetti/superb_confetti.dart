import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../theme/app_theme.dart';
import 'confetti_helper.dart';

class SuperbConfetti extends ConfettiBaseScreen {
  final VoidCallback? onClose;
  final String? jobId;
  const SuperbConfetti({super.key,this.onClose,this.jobId});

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
                    SizedBox(height: 30.h),
                    Container(
                      height: 150.h,
                      width: 150.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppTheme.color00A76F.withAlpha(19),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.color00A76F.withAlpha(40),
                            // #00A76F at 24% opacity
                            offset: const Offset(0, 6),
                            blurRadius: 8,
                            spreadRadius: 6,
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 100.h,
                          width: 100.h,
                          decoration: BoxDecoration(
                            color: AppTheme.color00A76F.withAlpha(162),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Icon(
                              Icons.check,
                              size: 78.r,
                              color: AppTheme.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 30.h),
                    Text(
                      'Superb!',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.color000D25,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      'You request has sent to admin.',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: AppTheme.color000D25,
                      ),
                    ),
                    SizedBox(height: 21.h),
                    Text(
                      'Your request ID is',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.color000D25,
                      ),
                    ),
                    Text(
                      jobId ?? '',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.color000D25,
                      ),
                    ),
                    SizedBox(height: 70.h),
                    StatefulBuilder(
                      builder: (context, setState) {
                        void startTimer(StateSetter setLocal) {
                          timer = Timer.periodic(const Duration(seconds: 1), (
                            t,
                          ) {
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
                          style: Theme.of(
                            context,
                          ).textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 12.sp,
                            color: AppTheme.color0F0258,
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void onConfettiClose(BuildContext context) {
   if(onClose != null){
     onClose!.call();
   }
  }

  @override
  bool get isShowConfetti => true;
}
