import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../../dashboard/cubit/bottom_nav_cubit.dart';

class FeatureListWidget extends StatelessWidget {
  const FeatureListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final features = [
      _Feature(
        backgroundImage: 'assets/images/circle_background.webp',
        iconImage: 'assets/images/all_deal.webp',
        label: 'All Deals',
        onTap: ()=> context.read<BottomNavCubit>().navigateToDeal(1,0)
      ),
      _Feature(
        backgroundImage: 'assets/images/circle_background.webp',
        iconImage: 'assets/images/hot_deal.webp',
        label: 'Hot Deal',
        onTap: ()=> context.read<BottomNavCubit>().navigateToDeal(1,1)
      ),
      _Feature(
        backgroundImage: 'assets/images/circle_background.webp',
        iconImage: 'assets/images/shop_now.webp',
        label: 'Shop Now',
          onTap: ()=> context.read<BottomNavCubit>().navigateToDeal(1,2)
      ),
      _Feature(
        backgroundImage: 'assets/images/circle_background.webp',
        iconImage: 'assets/images/new_arrivals.webp',
        label: 'New Arrivals',
          onTap: ()=> context.read<BottomNavCubit>().navigateToDeal(1,3)
      ),
    ];

    return Container(
      margin: EdgeInsets.only(left: 29.w,right: 29.w),
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: features
            .map((feature) => _FeatureItem(
          backgroundImage: feature.backgroundImage,
          iconImage: feature.iconImage,
          label: feature.label,
          onTap: feature.onTap,
        ))
            .toList(),
      ),
    );
  }
}

class _Feature {
  final String backgroundImage;
  final String iconImage;
  final String label;
  final VoidCallback onTap;

  _Feature({
    required this.backgroundImage,
    required this.iconImage,
    required this.label,
    required this.onTap
  });
}

class _FeatureItem extends StatelessWidget {
  final String backgroundImage;
  final String iconImage;
  final String label;
  final VoidCallback onTap;

  const _FeatureItem({
    required this.backgroundImage,
    required this.iconImage,
    required this.label,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          SizedBox(
            height: 52.h,
            width: 58.w,
            child: Stack(
              children: [
                Positioned(
                  top: 0.h,
                  left: 0.w,
                  child: Image.asset(
                    backgroundImage,
                    height: 40.h,
                    width: 40.w,
                  ),
                ),
                Positioned(
                  right: 0.w,
                  bottom: 0.h,
                  child: Image.asset(
                    iconImage,
                    height: 50.h,
                    width: 50.w,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(

              color: AppTheme.color333333,
              fontSize: 10.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
}
