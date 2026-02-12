import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_theme.dart';

class DottedImageUploadContainer extends StatelessWidget {
  final VoidCallback onTap;
  const DottedImageUploadContainer({required this.onTap, super.key});

  @override
  Widget build(BuildContext context) => Material(
      color: Colors.transparent,
      child: InkWell(
        splashColor: Colors.transparent,
        borderRadius: BorderRadius.circular(8.r),
        onTap: onTap,
        child: SizedBox(
          width: 90.w,
          height: 90.h,
          child: DottedBorder(
            // options: RoundedRectDottedBorderOptions(
            //   radius: Radius.circular(8.r),
            //   color: AppTheme.primaryColor.withAlpha(39),
            // ),
            child: Container(
              width: double.infinity,
              height: double.infinity,
              alignment: Alignment.center,
              child: Icon(Icons.add, color: AppTheme.primaryColor, size: 24.r),
            ),
          ),
        ),
      ),
    );
}