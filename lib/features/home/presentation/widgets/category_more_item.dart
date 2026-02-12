import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';




class MorecategoryItem extends StatelessWidget {
  const MorecategoryItem({super.key});

  @override
  Widget build(BuildContext context) => Column(
      children: [
        Container(
          height: 74.w,
          width: 74.w,
          decoration: BoxDecoration(
            color: AppTheme.lightGrey,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Center(
            child: Image.asset(
              AppAssets.more_image,
              height: 52.w,
              width: 52.w,
              fit: BoxFit.contain,
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'More',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            fontSize: 11.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
}

