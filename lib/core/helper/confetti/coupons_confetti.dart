import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../theme/app_theme.dart';
import 'confetti_helper.dart';

class CouponsConfetti extends ConfettiBaseScreen {
  final num coins;
  final num coupons;
  final VoidCallback onClose;
  final VoidCallback? onCloseAll;
  final bool showCloseIcon;
  final bool isFromSpin;

  const CouponsConfetti({
    required this.coins,
    required this.coupons,
    required this.onClose,
    this.onCloseAll,
    this.showCloseIcon = false,
    this.isFromSpin = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var counter = 5;
    Timer? timer;
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 6, sigmaY: 6),
            child: Container(
              color: Colors.black.withAlpha(76), // Slight tint over blur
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
                              Visibility(
                                visible: coins > 0,
                                child: Row(
                                  children: [
                                    Text(
                                      '+ $coins',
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
                              ),

                              Visibility(
                                visible: coupons > 0,
                                child: Row(
                                  children: [
                                    SizedBox(width: 10.w),
                                    Text(
                                      '+ $coupons',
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
                    SizedBox(height: 2.h),

                    Text(
                      isFromSpin && coins > 0
                          ? "You've just earned new coins! See \n you next week for another spin."
                          : (coins > 0 && coupons > 0)
                              ? 'You just received new gift voucher. Keep shopping'
                              : coins > 0
                                  ? 'You just received new coins. Keep shopping'
                                  : 'You just received new gift voucher. Keep shopping',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: AppTheme.color233038,),
                    ),
                    SizedBox(height: 52.h),
                    StatefulBuilder(
                      builder: (context, setState) {
                        void startTimer(StateSetter setLocal) {
                          timer = Timer.periodic(const Duration(seconds: 1), (
                              t,
                              ) {
                            if (counter <= 1) {
                              t.cancel();
                              if (context.mounted) {
                                try {
                                  onClose();
                                } catch (e) {}
                              }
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
          // Cross icon at top right corner of screen (optional)
          if (showCloseIcon)
            Positioned(
              top: MediaQuery.of(context).padding.top + 16.h,
              right: 16.w,
              child: GestureDetector(
                onTap: onCloseAll ?? onClose,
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
              child: coins > 0 && coupons > 0
                  ? Image.asset(
                "assets/images/coin_and_coupons.webp",
                height: 200.h,
                width: 200.w,
              )
                  : coins > 0 && coupons == 0 ?
              Image.asset(
                "assets/images/mx_coin_bg.webp",
                height: 200.h,
                width: 200.w,
              ) : Image.asset(
                "assets/images/coupons_win.webp",
                height: 200.h,
                width: 200.w,
              )

          ),
        ],
      ),
    );
  }

  @override
  void onConfettiClose(BuildContext context) {
    if(onClose != null){
      onClose.call();
    }
  }

  @override
  bool get isShowConfetti => true;
}