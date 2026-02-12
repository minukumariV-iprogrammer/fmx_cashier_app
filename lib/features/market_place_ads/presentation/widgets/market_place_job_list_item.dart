import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../../../service_provider/widgets/call_bottom_sheet.dart';
import '../../domain/entities/market_ad.dart';

class MarketplaceJobListItem extends StatelessWidget {
  final MarkerPlaceAd productAd;
  const MarketplaceJobListItem({required this.productAd, super.key});

  @override
  Widget build(BuildContext context) => InkWell(
      onTap: () {
        context.pushNamed(
          AppRoutes.marketPlaceAdsDetails,
          pathParameters: {'jobId': productAd.productId},
        );
      },
      child: Container(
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
                  CustomNetworkImage(
                    height: 80.h,
                    width: 80.w,
                    imageUrl: ApiConstants.s3BucketPathWithoutSlash + productAd.logo,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          productAd.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Text(
                            productAd.categoryName,
                            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                              // 3. Apply the text color
                              color: const Color(0xFF616161),
                            ),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        _buildDetailRow(context, AppIcons.locationDot, productAd.address),
                        SizedBox(height: 4.h),
                        _buildDetailRow(context, AppIcons.moneyBill, '₹${productAd.sellingPrice ?? 'N/A'}/m'),
                        SizedBox(height: 10.h),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h,),
                  Text(
                    DateFormat('d MMM yyyy').format(productAd.adsStartDate),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                      fontSize: 10.sp,
                      color: AppTheme.greyText,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              Divider(height: 0.5.h,color: AppTheme.grey,),
              SizedBox(height: 10.h),
              Text(
                productAd.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                  fontSize: 11.sp,
                  color: AppTheme.textBlack,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 10.h),
              Divider(height: 0.5.h,color: AppTheme.grey,),
              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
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
                          text: DateFormat('d MMM').format(productAd.adsEndDate),
                          style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                            color: AppTheme.primaryColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      showCallBottomSheet(context,productAd.phoneNumber ?? "","market");
                    },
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
      ),
    );


  Widget _buildDetailRow(BuildContext context, String icon, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
            icon,
            width: 16.w,
            height: 16.h,
        ),
        SizedBox(width: 8.w),
        Flexible(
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
      ],
    );
}