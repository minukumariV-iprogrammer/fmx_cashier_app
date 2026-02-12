import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';

class MenuItem extends StatelessWidget {
  final String? icon;
  final String title;

  const MenuItem({required this.title, super.key, this.icon});

  @override
  Widget build(BuildContext context) => Padding(
      padding: EdgeInsets.only(top: 10.h),
      child: InkWell(
        highlightColor: AppTheme.primaryColor,
        focusColor: AppTheme.primaryColor,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 16.h),
          padding: EdgeInsets.all(16.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha:0.2),
                spreadRadius: 1.r,
                blurRadius: 5.r,
              ),
            ],
          ),
          child: Row(
            children: [
              if(icon != null)
              Image.asset(icon ?? "",width: 16.w,height: 16.h,),
              if(icon != null)
              SizedBox(width: 16.w),
              Text(title,
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(
                  color: AppTheme.textBlack,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                ),),
              const Spacer(),
              Icon(Icons.arrow_forward_ios, size: 20.r, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
}