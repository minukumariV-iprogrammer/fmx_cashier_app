import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../service_provider/widgets/call_bottom_sheet.dart';
import '../../domain/entities/job_ad.dart';

class JobListItem extends StatelessWidget {
  final JobAd jobAd;
  const JobListItem({required this.jobAd, super.key});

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
                      jobAd.title.capitalize(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context,).textTheme.labelMedium?.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          jobAd.companyName.capitalize(),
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
                  // Image.asset(
                  //   AppIcons.shareNodes,
                  //   color: AppTheme.primaryColor,
                  //   width: 20.w,
                  //   height: 20.h,
                  // )
                ],
              ),
              SizedBox(height: 4.h),
              Padding(
                padding: EdgeInsets.only(left: 40.w + 12.w),
                child: Text(
                  jobAd.description.capitalize(),
                  maxLines: 2,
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
                  _buildDetailRow(context, AppIcons.locationDot, jobAd.location.capitalize()),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildDetailRow(context, AppIcons.briefCase, "${jobAd.experience.capitalize()}yr"),
                      _buildDetailRow(context, AppIcons.clock, jobAd.employmentType.capitalize()),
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
                          text: DateFormat('d MMM').format(jobAd.validTillDate),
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
                    onTap: () => showCallBottomSheet(context,jobAd.phoneNumber ?? "",'classified'),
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
            text.capitalize(),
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