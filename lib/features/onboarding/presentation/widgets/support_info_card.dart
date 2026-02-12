import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/theme/app_theme.dart';

class SupportInfoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? trailingText;
  final IconData icon;
  final VoidCallback? onTap;

  const SupportInfoCard({
    required this.title, required this.subtitle, required this.icon, super.key,
    this.trailingText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r), // Responsive radius
          side: BorderSide(color: Colors.grey.shade300),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.w), // Responsive padding
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500,fontSize: 12.sp,color: AppTheme.greyText)), // Use theme
                    SizedBox(height: 4.h), // Responsive height
                    Row(
                      children: [
                        Text(subtitle, style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600,fontSize: 14.sp)), // Use theme
                        if (trailingText != null)
                          Padding(
                            padding: EdgeInsets.only(left: 8.w),
                            child: Text(trailingText!, style: textTheme.bodySmall), // Use theme
                          ),
                      ],
                    ),
                    SizedBox(height: 2.h), //
                    Visibility(
                      visible: subtitle == Constant.supportPhoneNumber,
                      child: Text(
                        "Available from 08:00 to 09:00 (Monday to Saturday)",
                        style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600,fontSize: 10.sp,color: AppTheme.greyText),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(icon, color: AppTheme.primaryColor, size: 24.sp), // Responsive icon size
            ],
          ),
        ),
      ),
    );
  }
}