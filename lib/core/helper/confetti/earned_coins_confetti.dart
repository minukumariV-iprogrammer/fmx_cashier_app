// import 'dart:async';
// import 'dart:ui' as ui;
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../theme/app_theme.dart';
// import 'confetti_helper.dart';
//
// class EarnedCoinsConfetti extends ConfettiBaseScreen {
//   final num coins;
//   final VoidCallback onClose;
//
//   const EarnedCoinsConfetti({required this.coins, required this.onClose, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var counter = 3;
//     Timer? timer;
//     return Material(
//       color: Colors.transparent,
//       child: Stack(
//         children: [
//           BackdropFilter(
//             filter: ui.ImageFilter.blur(sigmaX: 6, sigmaY: 6),
//             child: Container(
//               color: Colors.black.withAlpha(76), // Slight tint over blur
//               width: double.infinity,
//               height: double.infinity,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 34.w),
//             child: Center(
//               child: Container(
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(24.r),
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     SizedBox(height: 188.h),
//                     Stack(
//                       alignment: Alignment.center,
//                       children: [
//                         Image.asset(
//                           "assets/images/coin_winner_container.webp",
//                           height: 61.h,
//                         ),
//                         Positioned(
//                           left: 80.w,
//                           right: 0.w,
//                           top: 10.h,
//                           child: Row(
//                             children: [
//                               Text(
//                                 '+ $coins',
//                                 style: Theme.of(context)
//                                     .textTheme
//                                     .labelMedium
//                                     ?.copyWith(
//                                     fontWeight: FontWeight.w600,
//                                     fontSize: 24.sp,
//                                     color: Colors.white),
//                               ),
//                               SizedBox(width: 10.w),
//                               Image.asset(
//                                 "assets/images/mx_coin.webp",
//                                 height: 20.h,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 37.h),
//                     Text(
//                       'Congratulations!',
//                       style: Theme.of(context).textTheme.labelMedium?.copyWith(
//                           fontSize: 24.sp,
//                           fontWeight: FontWeight.w700,
//                           color: AppTheme.color233038),
//                     ),
//                     Text(
//                       'You just earned new coins',
//                       style: Theme.of(context).textTheme.labelMedium?.copyWith(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppTheme.color233038),
//                     ),
//                     SizedBox(height: 52.h),
//                     StatefulBuilder(
//                       builder: (context, setState) {
//                         void startTimer(StateSetter setLocal) {
//                           timer = Timer.periodic(const Duration(seconds: 1), (
//                               t,
//                               ) {
//                             if (counter <= 1) {
//                               t.cancel();
//                             } else {
//                               counter--;
//                               if (context.mounted) {
//                                 setLocal(() {}); // Safe setState
//                               }
//                             }
//                           });
//                         }
//
//                         WidgetsBinding.instance.addPostFrameCallback((_) {
//                           if (timer == null || !timer!.isActive) {
//                             startTimer(setState);
//                           }
//                         });
//
//                         return Text(
//                           'Redirecting in $counter sec...',
//                           style: Theme.of(
//                             context,
//                           ).textTheme.labelMedium?.copyWith(
//                             fontWeight: FontWeight.w500,
//                             fontSize: 12.sp,
//                             color: AppTheme.color0F0258,
//                           ),
//                         );
//                       },
//                     ),
//                     SizedBox(height: 20.h),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Positioned(
//             top: -110.h,
//             left: 60.w,
//             bottom: 0,
//             child: Image.asset(
//               "assets/images/line.webp",
//               color: Colors.orange,
//               height: 101.h,
//               width: 126.w,
//             ),
//           ),
//           Positioned(
//             top: 160.h,
//             left: 0.w,
//             right: 0.w,
//             child: Image.asset(
//               "assets/images/mx_coin_bg.webp",
//               height: 200.h,
//               width: 200.w,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   void onConfettiClose(BuildContext context) {
//     if(onClose != null){
//       onClose.call();
//     }
//   }
//
//   @override
//   bool get isShowConfetti => true;
// }