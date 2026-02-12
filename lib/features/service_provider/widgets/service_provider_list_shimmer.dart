import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/asset_utils.dart';
import '../../../core/widgets/app_shimmer.dart';

class ServiceProviderListShimmer extends StatelessWidget {
  const ServiceProviderListShimmer({super.key});

  @override
  Widget build(BuildContext context) => Padding(
      padding: EdgeInsets.only(left: 16.w,right: 16.w,top: 20.h),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(width: 1.h, color: AppTheme.grey),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(39),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(10.r),
          child: Column(
            children: [
              Row(
                children: [
                  AppShimmerView(
                    shape: Shape.circle,
                    child: CircleAvatar(
                      backgroundImage: const AssetImage(''),
                      radius: 20.r,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AppShimmerView(
                                  child: Text(
                                    'spList.name',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelMedium?.copyWith(
                                      color: const Color(0XFF323232),
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 2.w,),
                                AppShimmerView(
                                  child: Row(
                                    children: [
                                      SizedBox(width: 5.w),
                                      Image.asset(
                                        AppIcons.verifiedCheck,
                                        width: 10.w,
                                        height: 10.h,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            AppShimmerView(
                              child: Text(
                                'spList.date',
                                style: Theme.of(
                                  context,
                                ).textTheme.labelMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.sp,
                                  color: AppTheme.color333333,
                                ),
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: 3.h),
                        AppShimmerView(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 6.w,
                              vertical: 2.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.colorF2F2F2,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Text(
                              'spList.category',
                              style: Theme.of(
                                context,
                              ).textTheme.labelMedium?.copyWith(
                                color: Colors.grey.shade900,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        AppShimmerView(
                          child: Text(
                            'spList.specialization',
                            style: Theme.of(
                              context,
                            ).textTheme.labelMedium?.copyWith(
                              color: Colors.black,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Divider(height: 1.h, color: AppTheme.colorCBCED1.withAlpha(51)),
              SizedBox(height: 6.h),
              Row(
                children: [
                  AppShimmerView(child: Image.asset(AppIcons.locationDot, width: 12.w, height: 16.h)),
                  SizedBox(width: 6.w),
                  AppShimmerView(
                    child: Text(
                      'spList.specialization',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppTheme.color333333,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      AppShimmerView(
                        child: Image.asset(
                          AppIcons.briefCase,
                          width: 13.w,
                          height: 12.h,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      AppShimmerView(
                        child: Text(
                          'specialization',
                          style: Theme.of(
                            context,
                          ).textTheme.labelMedium?.copyWith(
                            color: AppTheme.color333333,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      AppShimmerView(child: Image.asset(AppIcons.clock, width: 13.w, height: 12.h)),
                      SizedBox(width: 6.w),
                      AppShimmerView(
                        child: Text(
                          'spList.specialization',
                          style: Theme.of(
                            context,
                          ).textTheme.labelMedium?.copyWith(
                            color: AppTheme.color333333,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      AppShimmerView(
                        child: Image.asset(
                          AppIcons.moneyBill,
                          width: 13.w,
                          height: 12.h,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      AppShimmerView(
                        child: Text(
                          'Starts from ',
                          style: Theme.of(
                            context,
                          ).textTheme.labelMedium?.copyWith(
                            color: AppTheme.color333333,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 9.h),
              Divider(height: 1.h, color: AppTheme.colorCBCED1.withAlpha(51)),
              SizedBox(height: 7.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppShimmerView(
                    child: Text(
                      'Testimonial',
                      style: Theme.of(
                        context,
                      ).textTheme.labelMedium?.copyWith(
                        color: AppTheme.color333333,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  AppShimmerView(
                    child: Text(
                      'View Contact',
                      style: Theme.of(
                        context,
                      ).textTheme.labelMedium?.copyWith(
                        color: AppTheme.primaryColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
}
