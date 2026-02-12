import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/prize_entity.dart';

class PrizeWonDialog extends StatefulWidget {
  final PrizeEntity prize;
  const PrizeWonDialog({required this.prize, super.key});

  @override
  State<PrizeWonDialog> createState() => _PrizeWonDialogState();
}

class _PrizeWonDialogState extends State<PrizeWonDialog> {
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
                  "assets/images/line.webp",color: Colors.orange,
                  height: 101.h,
                  width: 126.w,
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Image.asset(
                  "assets/images/mx_coin_bg.webp",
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
            height: 204.h,
            padding: EdgeInsets.only(left: 25.w,right: 25.w,top: 0.h,bottom: 16.h),
            child: Column(
              children: [
                Stack(
                  children: [
                    Image.asset(
                      "assets/images/coin_winner_container.webp",
                      height: 61.h,
                    ),
                    Positioned(
                        left: 0,
                      right: 0,
                      top: 0,
                      bottom: 10,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                              "+${widget.prize.value}",
                              style : Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w600,fontSize: 24.sp,color: Colors.white)
                          ),
                          SizedBox(width: 10.w,),
                          Image.asset(
                            "assets/images/mx_coin.webp",
                            height: 24.h,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                    'Congratulations!',
                    textAlign: TextAlign.center,
                    style : Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700,fontSize: 24.sp)
                ),
                const SizedBox(height: 8),
                Text(
                    "You've just earned new coins! See you next week for another spin.",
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
