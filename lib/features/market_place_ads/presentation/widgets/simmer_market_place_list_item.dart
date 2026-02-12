import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/app_shimmer.dart';

class SimmerJobListItem extends StatelessWidget {
  const SimmerJobListItem({super.key});

  @override
  Widget build(BuildContext context) => Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(width: 1.h,color: AppTheme.grey),
        boxShadow: [
          BoxShadow(
          color: Colors.black.withValues(alpha:0.15),
          blurRadius: 20,
          offset: const Offset(0, -5),
        ),
          ]
      ),
      child: Padding(
        padding: EdgeInsets.all(10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppShimmerView(
                  child: Container(
                    height: 40.r,
                    width: 40.r,
                    decoration: const BoxDecoration(
                      color: Colors.orange,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.delivery_dining,
                      color: Colors.white,
                      size: 24.sp,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppShimmerView(
                        child: Text(
                          'Delivery Boy Rider',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      AppShimmerView(
                        child: Text(
                          'Swiggy-Instamart',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                AppShimmerView(
                  child: Image.asset(
                    AppIcons.shareNodes,
                    color: AppTheme.primaryColor,
                    width: 20.w,
                    height: 20.h,
                  ),
                )
              ],
            ),
            SizedBox(height: 4.h),
            Padding(
              padding: EdgeInsets.only(left: 40.w + 12.w),
              child: AppShimmerView(
                child: Text(
                  'Dedicated and reliable individual seeking a challenging role as a Delivery Rider with Swiggy. Possesses a strong...',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                    fontSize: 10.sp,
                    color: AppTheme.greyText,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            Divider(height: 0.5.h,),
            SizedBox(height: 10.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailRow(context, AppIcons.locationDot, 'Swiggy Hub, GPO, Rajnandgaon'),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildDetailRow(context, AppIcons.briefCase, '---'),
                    _buildDetailRow(context, AppIcons.clock, 'Full Time'),
                    _buildDetailRow(context, AppIcons.moneyBill, '₹28000/m'),
                  ],
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Divider(height: 0.5.h,),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppShimmerView(
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Valid till ',
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            fontSize: 12.sp,
                            color: AppTheme.colorFF30B0C7,
                            fontWeight: FontWeight.w500,
                          ),),
                        TextSpan(
                          text: '20 May',
                          style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                            color: AppTheme.primaryColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                AppShimmerView(
                  child: Text(
                    'Contact Now',
                    style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                      fontSize: 12.sp,
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

  Widget _buildDetailRow(BuildContext context, String icon, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppShimmerView(
          child: Image.asset(
              icon,
              width: 16.w,
              height: 16.h,
          ),
        ),
        SizedBox(width: 8.w),
        Flexible(
          child: AppShimmerView(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                fontSize: 11.sp,
                color: AppTheme.textBlack,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
}
