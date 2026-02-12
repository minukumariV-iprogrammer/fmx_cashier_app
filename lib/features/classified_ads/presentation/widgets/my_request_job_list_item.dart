import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../domain/entities/job_ad.dart';
import 'status_badge.dart';

class MyRequestJobListItem extends StatelessWidget {
  final JobAd jobAd;
  const MyRequestJobListItem({required this.jobAd, super.key});

  @override
  Widget build(BuildContext context) => InkWell(
      onTap: () {
        context.pushNamed(
          AppRoutes.classifiedAdsDetails,
          pathParameters: {'jobId': jobAd.jobId},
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
                  ClipOval(
                    child: Image.network(
                      ApiConstants.s3BucketPathWithoutSlash+jobAd.companyLogoUrl,
                      fit: BoxFit.cover,
                      height: 40.r,
                      width: 40.r,
                      color: Colors.black.withValues(alpha:0.4),
                      colorBlendMode: BlendMode.darken,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 40.r,
                        width: 40.r,
                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.delivery_dining, color: Colors.white, size: 24.r),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                      jobAd.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          jobAd.companyName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    DateFormat('d MMM yyyy').format(jobAd.postedDate),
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
              Padding(
                padding: EdgeInsets.only(left: 40.w + 12.w),
                child: Text(
                  jobAd.uniqueId,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                    fontSize: 10.sp,
                    color: AppTheme.greyText,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              Divider(height: 0.5.h,),
              SizedBox(height: 10.h),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDetailRow(context, AppIcons.locationDot, jobAd.location),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildDetailRow(context, AppIcons.briefCase, "${jobAd.experience}yr"),
                      _buildDetailRow(context, AppIcons.clock, jobAd.employmentType),
                      _buildDetailRow(context, AppIcons.moneyBill, '₹${jobAd.salary?.toStringAsFixed(0) ?? 'N/A'}/m'),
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
                  StatusBadge(status: jobAd.status),
                  Text(
                    'View',
                    style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                      fontSize: 12.sp,
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w500,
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
