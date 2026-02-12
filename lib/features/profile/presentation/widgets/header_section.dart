import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/theme/app_theme.dart';


class HeaderSection extends StatelessWidget {
  final String userName;
  final String profileImage;

  final num kycStatus;
  const HeaderSection({required this.userName, required this.profileImage, required this.kycStatus, super.key});

  @override
  Widget build(BuildContext context) => Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          height: 162.h + 40.h,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFC143), Color(0xFFFE8B00)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30.r),
              bottomRight: Radius.circular(30.r),
            ),
          ),
        ),
        Positioned(
          bottom: 12.h,
          left: 0,
          right: 0,
          child:  InkWell(
            onTap: () {
              context.push(AppRoutes.myRewards);
            },
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                ),
                children: [
                  TextSpan(text: 'Check overall journey and earning. ',
                    style: Theme.of(
                    context,
                  ).textTheme.labelMedium?.copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),),
                  TextSpan(
                    text: 'View Summary',
                    style: Theme.of(
                      context,
                    ).textTheme.labelMedium?.copyWith(
                      color: AppTheme.primaryColor,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 166.h,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFF1F1F1),
                  Color(0xFFEFD9C9),
                  Color(0xFFE5B99C),
                  Color(0xFFB1AAEC),
                  Color(0xFFE5B99C),
                  Color(0xFFEFD9C9),
                  Color(0xFF88AEE1),
                  Color(0xFFF1F1F1),
                ],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30.r),
                bottomRight: Radius.circular(30.r),
              ),
            ),
          ),
        ),
        Positioned(
            left: 16.w,
            top: 16.h,
            child: InkWell(
                onTap: () {
                  context.pop();
                },
                child: const Icon(Icons.arrow_back))),
        Positioned(
          top: 25.h,
          child: Column(
            children: [
              CircleAvatar(
                radius: 40.r,
                backgroundColor: AppTheme.primaryColor,
                child: ClipOval(
                  child: Image.network(
                    ApiConstants.s3BucketPathWithoutSlash + profileImage,
                    fit: BoxFit.cover,
                    width: 80.r,
                    height: 80.r,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.person,
                        size: 50.r,
                        color: Colors.white,
                      )
                  ),
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                userName,
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(
                  color: AppTheme.textBlack,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 6.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: kycStatus == 0 ? AppTheme.secondaryLightColor : AppTheme.color3ABE19,
                  borderRadius: BorderRadius.circular(10.r),
                  boxShadow: [
                    BoxShadow(
                      color: (kycStatus == 0 ? AppTheme.secondaryLightColor : AppTheme.color3ABE19).withAlpha(2),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ]
                ),
                child: Center(
                  child: Text(
                    kycStatus == 0 ? "KYC Pending" : "KYC Completed",
                    textAlign: TextAlign.center,
                    style: Theme.of(
                      context,
                    ).textTheme.labelMedium?.copyWith(
                      color: AppTheme.textBlack,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 6.h),
            ],
          ),
        ),
      ],
    );
}
