import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';

class ClassifiedAdsAppBar extends StatelessWidget {
  const ClassifiedAdsAppBar({super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
      height: 170.h,
      child: Stack(
        children: [
          Positioned(
            top: 90.h,
            left: 0,
            right: 0,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 80.h,
                  decoration: BoxDecoration(
                    color: AppTheme.colorEBEDF0,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40.r),
                      bottomRight: Radius.circular(40.r),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.09),
                        offset: const Offset(0, 4),
                      ),
                    ]
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 39.h),
                  child: InkWell(
                    onTap: () {
                      context.push(AppRoutes.classifiedMyRequestAdScreen);
                    },
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'My Request.'" ",
                            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: AppTheme.textBlack,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                            ),),
                          TextSpan(
                            text: 'View All',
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
                ),
              ],
            ),
          ),
          Column(
            children: [
              Container(
                padding: EdgeInsets.only(
                  top: 18.h,
                  left: 18.w,
                  right: 14.w,
                  bottom: 34.h,
                ),
                width: double.infinity,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage('assets/images/deal_header.webp'),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(40.r),
                    bottomRight: Radius.circular(40.r),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        InkWell(
                            onTap: () {
                              context.pop();
                            },
                            child: const Icon(Icons.arrow_back,color: Colors.white,)),
                        VerticalDivider(width: 6.w,),
                        Text(
                          'Classified Ads',
                          style: Theme.of(
                            context,
                          ).textTheme.labelMedium?.copyWith(
                            color: AppTheme.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h,),
                    Container(
                      height: 40.h,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppTheme.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: EdgeInsets.only(left: 16.w, right: 16.w),
                      child: Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                context.push(AppRoutes.searchClassifiedAds);
                              },
                              child: TextField(
                                enabled: false,
                                decoration: InputDecoration(
                                  fillColor: Colors.transparent,
                                  hintText: "Search for job",
                                  hintStyle: const TextStyle(color: Colors.grey),
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  disabledBorder: InputBorder.none,
                                  isCollapsed: true,
                                  contentPadding: EdgeInsets.only(
                                    top: 5.h,
                                    bottom: 5.h,
                                  ),
                                ),
                                style: Theme.of(
                                  context,
                                ).textTheme.labelSmall?.copyWith(
                                  color: AppTheme.black,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                          // Image.asset(
                          //   'assets/images/mic.webp',
                          //   height: 20.h,
                          //   width: 20.w,
                          // ),
                          // Container(
                          //   margin: EdgeInsets.symmetric(horizontal: 16.w),
                          //   height: double.infinity,
                          //   width: 1.w,
                          //   color: AppTheme.colorB2B2B2,
                          // ),
                          // Image.asset(
                          //   'assets/images/filter.webp',
                          //   height: 20.h,
                          //   width: 20.w,
                          // ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
}