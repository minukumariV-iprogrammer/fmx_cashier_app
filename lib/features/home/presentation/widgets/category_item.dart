import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../../domain/entities/service_category.dart';

class CategoriesShimmer extends StatelessWidget {
  const CategoriesShimmer({super.key});

  @override
  Widget build(BuildContext context) => Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Wrap(
        spacing: 12.w,
        runSpacing: 12.h,
        children: List.generate(8, (_) => SizedBox(
            width: 80.w,
            child: Column(
              children: [
                AppShimmerView(
                  child: Container(
                    height: 80.w, // Use .w for height to maintain aspect ratio
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                AppShimmerView(
                  child: Container(
                    height: 12.h,
                    width: 60.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ),
              ],
            ),
          )).toList(),
      ),
    );
}

class CategoryItem extends StatelessWidget {
  final ServiceCategory serviceCategory;
  final int index;

  const CategoryItem(this.serviceCategory,this.index, {super.key});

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
            child: CustomNetworkImage(
              height: 50.h,
              width: 50.h,
              isCircular: true,
              imageUrl: serviceCategory.logo ?? "",
            ),
          ),
        ),
        SizedBox(height: 8.h),
        // Category Name Text
        SizedBox(
          width: 80.w,
          child: Text(
            serviceCategory.name?.capitalize() ?? "",
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontSize: 11.sp,
              color: AppTheme.textPrimaryColor,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
}