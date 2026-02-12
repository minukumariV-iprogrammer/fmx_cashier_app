import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/theme/app_theme.dart';

class MenuCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;
  final String imagePath; // Changed from Widget to String
  final VoidCallback onTap;

  const MenuCard({required this.title, required this.subtitle, required this.color, required this.imagePath, required this.onTap, super.key,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 80.h,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Main card content container
            Positioned(
              top: 12.h,
              left: 17.w,
              right: 16.w,
              child: Container(
                height: 64.h,
                padding: EdgeInsets.only(left: 74.w, right: 8.w), // Adjusted padding
                decoration: BoxDecoration(
                  color: color, // Use the passed color
                  borderRadius: BorderRadius.circular(10.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha:0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Text content, expanded to take available space
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title, // Use the passed title
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppTheme.textBlack,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            subtitle, // Use the passed subtitle
                            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: AppTheme.textBlack.withValues(alpha:0.9),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    // Right arrow button
                    Container(
                      height: 32.w,
                      width: 32.w,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.arrow_forward_ios,
                          size: 16.sp,
                          color: AppTheme.textBlack,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Decorative image on the left
            Positioned(
              top: 0,
              left: 24.w,
              bottom: 0,
              child: IgnorePointer(
                // Use Image.asset with the provided path
                child: Image.asset(
                  imagePath,
                  height: 56.h,
                  width: 56.w,
                  // Add an error builder for robustness
                  errorBuilder: (context, error, stackTrace) => Container(
                      height: 56.h,
                      width: 56.w,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha:0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        color: Colors.white,
                        size: 35.sp,
                      ),
                    ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
}
