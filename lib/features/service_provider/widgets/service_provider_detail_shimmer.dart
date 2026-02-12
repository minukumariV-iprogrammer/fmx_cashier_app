import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/asset_utils.dart';
import '../../../core/widgets/app_shimmer.dart';

class ServiceProviderDetailShimmer extends StatelessWidget {
  const ServiceProviderDetailShimmer({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AppShimmerView(
                child: Image.network(
                  '',
                  height: 200.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  colorBlendMode: BlendMode.darken,
                  errorBuilder: (context, error, stackTrace) => Container(
                      height: 200.h,
                      width: double.infinity,
                      color: Colors.grey,
                    ),
                ),
              ),
            ],
          ),
          Container(
            transform: Matrix4.translationValues(0.0, -20.h, 0.0),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.r),
                      topRight: Radius.circular(20.r),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 60.h),
                            Divider(height: 40.h),
                            Row(
                              children: [
                                AppShimmerView(
                                  child: Image.asset(
                                    AppIcons.locationDot,
                                    width: 12.w,
                                    height: 16.h,
                                  ),
                                ),
                                SizedBox(width: 6.w),
                                AppShimmerView(
                                  child: Text(
                                    'Asha Nagar, Rajnandgaon',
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
                                        '21 Years',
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
                                        AppIcons.clock,
                                        width: 13.w,
                                        height: 12.h,
                                      ),
                                    ),
                                    SizedBox(width: 6.w),
                                    AppShimmerView(
                                      child: Text(
                                        '12:00 -17:00',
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
                                        'Starts from ₹3000',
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
                            // _buildJobInfoGrid(context),
                            Divider(height: 40.h),
                            _socialMediaHandleWidgetShimmer(),
                            Divider(height: 40.h),
                            SizedBox(height: 24.h),
                            AppShimmerView(child: SizedBox(
                                height: 20.h,
                                child: const Text('Photo'))),
                            SizedBox(height:10.h),
                            AppShimmerView(
                              child: SizedBox(
                                width: double.infinity,
                                height: 150.h,
                              ),
                            ),
                            SizedBox(height:20.h),
                            AppShimmerView(child: SizedBox(
                                height: 20.h,
                                child: const Text('Photo'))),
                            SizedBox(height:10.h),
                            AppShimmerView(
                              child: SizedBox(
                                width: double.infinity,
                                height: 150.h,
                              ),
                            ),
                            SizedBox(height:20.h),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r),
                                border: Border.all(color: AppTheme.colorD3D3D3),
                                color: AppTheme.color6750A5.withAlpha(20),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.r,
                                  vertical: 3.r,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    AppShimmerView(
                                      child: Image.asset(
                                        AppIcons.verifiedCheck,
                                        width: 12.w,
                                        height: 12.h,
                                      ),
                                    ),
                                    SizedBox(width: 4.w),
                                    AppShimmerView(
                                      child: Text(
                                        'FaydaMX Verified',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.labelMedium?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 10.sp,
                                          color: AppTheme.color1A1A1A,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: 12.h),
                            AppShimmerView(
                              child: Text(
                                'Experienced and skilled carpenter with a passion for craftsmanship and attention to detail, providing high-quality carpentry services for residential and commercial projects',
                                style: Theme.of(
                                  context,
                                ).textTheme.labelMedium?.copyWith(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16.sp,
                                  color: AppTheme.color4B4958,
                                ),
                              ),
                            ),
                            SizedBox(height: 12.h),
                            AppShimmerView(
                              child: Text(
                                'Contact:',
                                style: Theme.of(
                                  context,
                                ).textTheme.bodyLarge?.copyWith(
                                  color: AppTheme.textBlack,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            SizedBox(height: 3.h),
                            _buildContactButtonsShimmer(context),
                            SizedBox(height: 20.h),
                            AppShimmerView(
                              child: Container(
                                height: 50.h,
                              ),
                            ),
                            SizedBox(height: 20.h),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: -26.h,
                  left: 16.w,
                  right: 16.w,
                  child: _buildJobHeader(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  Widget _buildContactButtonsShimmer(BuildContext context) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppShimmerView(
          child: Container(
            width: 70.w,
            height: 20.h,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10)
            ),
          ),
        ),

        SizedBox(width: 8.w),
        AppShimmerView(
          child: Container(
            width: 126.w,
            height: 20.h,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10)
            ),
          ),
        ),
      ],
    );

  Widget _socialMediaHandleWidgetShimmer() => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppShimmerView(
          shape: Shape.circle,
          child: SizedBox(height: 50.h,width: 50.w,),
        ),
        AppShimmerView(
          shape: Shape.circle,
          child: SizedBox(height: 50.h,width: 50.w,),
        ),
        AppShimmerView(
          shape: Shape.circle,
          child: SizedBox(height: 50.h,width: 50.w,),
        ),
        AppShimmerView(
          shape: Shape.circle,
          child: SizedBox(height: 50.h,width: 50.w,),
        ),
        AppShimmerView(
          shape: Shape.circle,
          child: SizedBox(height: 50.h,width: 50.w,),
        ),
      ],
    );
  Widget _buildJobHeader(BuildContext context) => Row(
      children: [
        AppShimmerView(
          shape: Shape.circle,
          child: SizedBox(
            height: 96.r,
            width: 96.r,
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 26.h),
              Row(
                children: [
                  AppShimmerView(
                    child: Text(
                      'Sunil Das',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppTheme.textPrimaryColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 3.h),
              AppShimmerView(child:Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: AppTheme.colorF2F2F2,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6.r, vertical: 2.r),
                  child: Text(
                    'Carpenter',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppTheme.textBlack,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),),
              SizedBox(height: 3.h),
              AppShimmerView(
                child: Text(
                  'ID: SP25SD101',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.color4D4D4D,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
        AppShimmerView(child: Image.asset(AppIcons.download, height: 16.h, width: 16.w)),
      ],
    );
}