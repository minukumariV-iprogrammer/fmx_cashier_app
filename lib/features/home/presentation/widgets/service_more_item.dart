import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';

class ServiceMorecategoryItem extends StatelessWidget {
  const ServiceMorecategoryItem({super.key});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      SizedBox(
        height: 120.w,
        width: 80.w,
        child: Container(
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            color: const Color(0xFFE6EBF6),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child:Image.asset(
                  AppAssets.more,
                  height: 65.h,
                  width: 65.h,

                ),
              ),
              SizedBox(height: 6.h),
              Flexible(
                child: Text(
                    'More',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 11.sp,
                      color: AppTheme.textPrimaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}