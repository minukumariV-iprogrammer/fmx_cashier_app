import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';

class MenuItemWithoutContainer extends StatelessWidget {
  final String icon;
  final String title;

  const MenuItemWithoutContainer({required this.icon, required this.title, super.key});

  @override
  Widget build(BuildContext context) => Padding(
      padding: EdgeInsets.only(top: 14.h),
      child: InkWell(
        highlightColor: AppTheme.primaryColor,
        focusColor: AppTheme.primaryColor,
        child: Row(
          children: [
            Image.asset(icon,width: 16.w,height: 16.h,color: Colors.grey,),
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
            Icon(Icons.arrow_forward_ios, size: 16.r, color: Colors.grey),
          ],
        ),
      ),
    );
}