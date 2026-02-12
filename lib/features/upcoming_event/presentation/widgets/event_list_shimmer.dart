import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_shimmer.dart';

class EventListShimmer extends StatelessWidget {
  const EventListShimmer({super.key});

  /// A helper to build the grey placeholder boxes.
  Widget _buildPlaceholder({required double height, required double width}) => AppShimmerView(
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          // The shimmer effect will be drawn on top of this color.
          color: Colors.white,
          borderRadius: BorderRadius.circular(4.r),
        ),
      ),
    );

  @override
  Widget build(BuildContext context) =>
    // The entire skeleton is wrapped in your AppShimmerView.
    Padding(
      padding: EdgeInsets.only(top: 10.h),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: AppTheme.grey,
          ),
          borderRadius: BorderRadius.circular(10.r),
        ),
        width: 327.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppShimmerView(
              child: Container(
                height: 180.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10.r),
                    topRight: Radius.circular(10.r),
                  ),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: AppTheme.colorFFFFF6,
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10.r),
                    bottomRight: Radius.circular(10.r)),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                child: Column(
                  children: [
                    SizedBox(height: 6.h),
                    _buildPlaceholder(height: 20.h, width: 120.w),
                    SizedBox(height: 8.h),
                    _buildPlaceholder(height: 12.h, width: 250.w),
                    SizedBox(height: 6.h),
                    _buildPlaceholder(height: 13.h, width: 180.w),
                    SizedBox(height: 6.h),
                    _buildPlaceholder(height: 12.h, width: 200.w),
                    SizedBox(height: 10.h),
                    // 3. Footer Placeholder
                    Divider(color: const Color(0xFFE0E0E0), thickness: 1.h),
                    SizedBox(height: 8.h),
                    Padding(
                      padding: EdgeInsets.only(bottom: 4.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // "Eligible Coupons" / "Winnings" placeholder
                          _buildPlaceholder(height: 14.h, width: 130.w),
                          // "See winner list" placeholder
                          _buildPlaceholder(height: 14.h, width: 90.w),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );

}