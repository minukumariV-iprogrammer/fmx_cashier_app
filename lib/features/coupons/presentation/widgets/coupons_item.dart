import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../domain/entities/coupon_entity.dart';

class CouponsItem extends StatelessWidget {
  final CouponEntity coupon;
  final int tabIndex;

  const CouponsItem({
    required this.coupon, required this.tabIndex, super.key,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.labelMedium;
    final formattedDate = DateFormat('d MMM yyyy').format(coupon.transactionDateTime);
    final formattedTime = DateFormat('hh:mm a').format(coupon.transactionDateTime);
    final baseTextStyle = Theme.of(context).textTheme.labelSmall?.copyWith(
      fontSize: 10.sp,
      color: AppTheme.colorDB0700,
      fontWeight: FontWeight.w500,
    );
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        image: tabIndex == 1 ? DecorationImage(image: AssetImage(AppAssets.couponsBackground), fit: BoxFit.cover) : null,
        borderRadius: BorderRadius.circular(10.r),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 5),
          )
        ],
        border: Border.all(color: AppTheme.grey),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          top: 10.h,
          left: 10.w,
          right: 10.w,
          bottom: 7.h,
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 10.h),
                  child: Stack(
                    children: [
                      SizedBox(width: 74.w, height: 74.h, child: Image.asset(AppAssets.couponsList),),
                      if (coupon.isClaimed && tabIndex == 1)
                        Positioned(
                          child: Image.asset(AppAssets.claimed, width: 80.w, height: 70.h),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: 6.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            if (coupon.transactionId != null)
                              Text(
                                'Transaction ID:',
                                style: textTheme?.copyWith(
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppTheme.color525A63,
                                ),
                              ),
                            const Spacer(),
                            Text(
                              formattedDate,
                              style: textTheme?.copyWith(
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(width: 3.w),
                            Container(width: 1.w, height: 11.h, color: AppTheme.color626262),
                            SizedBox(width: 3.w),
                            Text(
                              formattedTime,
                              style: textTheme?.copyWith(
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          '${coupon.transactionId}',
                          style: textTheme?.copyWith(
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w400,
                            color: AppTheme.color525A63,
                          ),
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          'Coupon ID: ${coupon.couponId}',
                          style: textTheme?.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 10.sp,
                              color: AppTheme.color5FAF50),
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          "${coupon.storeName} [${coupon.storeDisplayId}]",
                          style: textTheme?.copyWith(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 3.h),
                        if (coupon.storeAddress?.isNotEmpty ?? false)
                          Row(
                            children: [
                              Image.asset(AppIcons.locationDot, width: 12.w, height: 16.h),
                              SizedBox(width: 6.w),
                              Expanded(
                                child: Text(
                                  coupon.storeAddress!,
                                  style: textTheme?.copyWith(
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppTheme.color4B4958,
                                  ),
                                ),
                              ),
                            ],
                          ),


                           if(!coupon.expiredOn.toLowerCase().contains("expired") && !coupon.isClaimed && tabIndex == 1)
                             Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 6.h,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.20),
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              child: RichText(
                                text: TextSpan(
                                  style: baseTextStyle,
                                  children: [
                                    const TextSpan(
                                      text: 'Redeem Before: ',
                                    ),
                                    TextSpan(
                                      text: coupon.expiredOn,
                                      style: baseTextStyle?.copyWith(
                                          fontWeight: FontWeight.w700
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        if(coupon.expiredOn.toLowerCase().contains("expired") && !coupon.isClaimed && tabIndex ==1 )
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 6.h,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0x33637381),
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child:
                                  Text(
                                    coupon.expiredOn,
                                    style: baseTextStyle?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      color: Colors.black
                                    ),
                                  ),

                          )
                      ],
                    ),
                  ),
                ),
              ],
            ),
            !coupon.isClaimed && tabIndex == 1
            ? const Divider()
            : const SizedBox.shrink(),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // if (coupon.onViewDetail != null)
                //   GestureDetector(
                //     onTap: coupon.onViewDetail,
                //     child: Text(
                //       'View Detail',
                //       style: textTheme?.copyWith(
                //         fontWeight: FontWeight.w500,
                //         fontSize: 13.sp,
                //         color: AppTheme.primaryColor,
                //       ),
                //     ),
                //   ),
                if ( !coupon.isClaimed && tabIndex == 1)
                  InkWell(
                    onTap: () {
                      context.pushNamed(
                        AppRoutes.storeDetails,
                        pathParameters: {'storeId': coupon.storeId},
                      );
                    },
                    child: Text(
                      'View Store & Claim Gift',
                      style: textTheme?.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 12.sp,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class CouponsItemShimmer extends StatelessWidget {
  const CouponsItemShimmer({super.key,});

  @override
  Widget build(BuildContext context) => Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: AppTheme.colorCBCED1.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
        border: Border.all(color: AppTheme.colorCBCED1),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          top: 10.h,
          left: 10.w,
          right: 10.w,
          bottom: 7.h,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppShimmerView(child: SizedBox(width: 74.w, height: 74.h, child: Image.asset(AppAssets.couponsList),)),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 6.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppShimmerView(child: Text('Transaction',)),
                        AppShimmerView(child: Text("Sample")),
                        AppShimmerView(child: Text("Sample")),
                      ],
                    ),
                    SizedBox(height: 3.h),
                    const AppShimmerView(child: Text('Coupon ID:')),
                    SizedBox(height: 6.h),
                    const AppShimmerView(child: Text("coupon",)),
                    SizedBox(height: 3.h),
                      Row(
                        children: [
                          AppShimmerView(child: Image.asset(AppIcons.locationDot, width: 12.w, height: 16.h)),
                          SizedBox(width: 6.w),
                          const Expanded(
                            child: AppShimmerView(child: Text("coupon.")),
                          ),
                        ],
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
