import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../../domain/entities/service_category.dart';

class ServiceItem extends StatelessWidget {
  final ServiceCategory service;

  const ServiceItem({required this.service, super.key,
  });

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
                  child: CustomNetworkImage(
                    height: 65.h,
                    width: 65.h,
                    imageUrl: service.logo ?? "",
                  ),
                ),
                SizedBox(height: 6.h),
                Flexible(
                  child: Text(
                      (service.name ?? "").capitalize(),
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

class ServicesShimmer extends StatelessWidget {
  const ServicesShimmer({super.key});
  @override
  Widget build(BuildContext context) => Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Shimmer for the title
          AppShimmerView(
            child: Container(
              height: 14.h,
              width: 70.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
          ),
          SizedBox(height: 10.h),
          Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            children: List.generate(4, (_) => AppShimmerView(
                child: Container(
                  width: 114,
                  height: 78,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                ),
              )).toList(),
          ),
        ],
      ),
    );
}