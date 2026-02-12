import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/theme/app_theme.dart';

class CompleteProfileCard extends StatelessWidget {
  const CompleteProfileCard({super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
      height: 80.h,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 12.h,
            left: 17.w,
            right: 16.w,
            child: Container(
              height: 64.h,
              padding: EdgeInsets.only(left: 60.w, right: 16.w),
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: AssetImage('assets/images/confirm_profile_bg_card.webp'),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 14.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Complete your profile",
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            
                            color: AppTheme.black,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            Text(
                              "and get 20",
                              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                
                                color: AppTheme.black,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Image.asset(
                              'assets/images/mx_coin.webp',
                              height: 18.h,
                              width: 18.w,
                            ),
                            Text(
                              "coins",
                              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                
                                color: AppTheme.black,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),

                      ],
                    ),
                  ),
                  Container(
                    height: 30.w,
                    width: 30.w,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Image.asset(
                        'assets/images/right_arrow.webp',
                        height: 18.h,
                        width: 18.w,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 3,
            left: 24,
            child: Image.asset(
              'assets/images/mystery_user_badge_image.webp',
              height: 70.h,
              width: 70.w,
            ),
          ),
        ],
      ),
    );
}
