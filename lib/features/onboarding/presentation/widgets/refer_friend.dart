import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../dashboard/cubit/bottom_nav_cubit.dart';

class ReferFriend extends StatelessWidget {
  const ReferFriend({super.key});

  @override
  Widget build(BuildContext context) => Container(
      padding: EdgeInsets.only(left: 20.w, top: 15, bottom: 15.5.h),
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.1), // 10% opacity
            offset: const Offset(2, 4), // X: 2, Y: 4
            blurRadius: 6,
          ),
        ],
        image: const DecorationImage(
          image: AssetImage(
            'assets/images/background.webp',
          ), // or NetworkImage, FileImage, etc.
          fit: BoxFit.cover, // adjust this to control image fitting
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppTheme.textPrimaryColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  children: [
                    TextSpan(
                      text: "Refer your Friend & get \n",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppTheme.textPrimaryColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: "10%",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppTheme.textPrimaryColor,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: " of their earnings\n every time they shop",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppTheme.textPrimaryColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14.49),
              OutlinedButton(
                  onPressed: () {
                    context.read<BottomNavCubit>().changePage(3);
                  },
                  child: Text(
                "Refer Now", style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.blueShade,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ))
            ],
          ),
          Padding(
            padding: EdgeInsets.only(right: 23.w, top: 21.h, bottom: 4.h),
            child: Image.asset(
              'assets/images/coins.webp',
              height: 112,
              width: 104,
            ),
          ),
        ],
      ),
    );
}
