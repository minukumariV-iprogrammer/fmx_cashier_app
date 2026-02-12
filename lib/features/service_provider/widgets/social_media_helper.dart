import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';

class SocialMediaHelper extends StatelessWidget {
  final VoidCallback? onTap;
  final String title;
  final String iconPath;

  const SocialMediaHelper({
    required this.title, required this.iconPath, super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 50.w,
            height: 50.h,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.colorFFF4E6,
            ),
            child: Center(
              child: Image.asset(
                iconPath,
                color: AppTheme.primaryColor,
                width: 16.w,
                height: 16.h,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(height: 3.h),
          Text(
            title,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: AppTheme.color1C1C1B,
            ),
          ),
        ],
      ),
    );
}
