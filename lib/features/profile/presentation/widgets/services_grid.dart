import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';

class ServicesGrid extends StatelessWidget {
  const ServicesGrid({super.key});

  // Sample data for the service items
  static const _services = [
    {
    'label': 'Personal\ndetails',
    'image': 'assets/images/personal_details.webp',
    'route': AppRoutes.personalDetails,
    },
    {
      'label': 'Reward\nCalculator',
      'image': 'assets/images/reward_calculator.webp',
      'route': AppRoutes.rewardAndCalculator,
    },
    {
      'label': 'Service\nProviders',
      'image': 'assets/images/service_providers.webp',
      'route': AppRoutes.serviceProviders,
    },
    {
      'label': 'Classified\nAds',
      'image': 'assets/images/classified_ads.webp',
      'route': AppRoutes.classifiedAds,
    },
    {
      'label': 'Marketplace',
      'image': 'assets/images/marketplace.webp',
      'route': AppRoutes.marketPlaceAds,
    },
    {
      'label': 'Refer & Earn ',
      'image': 'assets/images/refer_and_earn.webp',
      'route': AppRoutes.referral,
    },
    {
      'label': 'Upcoming Events',
      'image': 'assets/images/reward_calculator.webp',
      'route': AppRoutes.upcomingEvents,
    },
    {
      'label': 'My Coupon History',
      'image': 'assets/images/reward_calculator.webp',
      'route': AppRoutes.couponHistory,
    },

  ];

  @override
  Widget build(BuildContext context) => Padding(
      padding: EdgeInsets.only(left: 16.w,right: 16.w),
      child: Wrap(
        spacing: 10.w,
        runSpacing: 16.h,
        children: _services.map((service) => InkWell(
            onTap: () => context.push(service['route'] as String),
            borderRadius: BorderRadius.circular(12.r),
            child: _ServiceItem(
              imageName: service['image'] as String,
              label: service['label'] as String,
            ),
          )).toList(),
      ),
    );
}

class _ServiceItem extends StatelessWidget {
  // Changed to a Widget to allow for placeholder icons easily.
  final String imageName;
  final String label;

  const _ServiceItem({required this.imageName, required this.label});

  @override
  Widget build(BuildContext context) => SizedBox(
      height: 116.w,
      width: 80.w,
      child: Column(
        children: [
          Container(
            width: 74.w,
            height: 74.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: AppTheme.primaryColor)
            ),
            child: Center(child: Image.asset(imageName, height: 24.h, width: 24.w)),
          ),
          SizedBox(height: 6.h),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.black,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
}
