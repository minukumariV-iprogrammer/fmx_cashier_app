import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/navigation/app_routers.dart';
import '../../../core/theme/app_theme.dart';

class ServiceProviderBanner extends StatelessWidget {
  const ServiceProviderBanner({super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
      height: 170.h,
      child: Stack(
        children: [
          Positioned(
            top: 60.h,
            left: 1.r,
            right: 1.r,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: double.infinity,
                  height: 60.h,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(100),
                        blurRadius: 20.r,
                        offset: const Offset(0, -5),
                      ),
                    ],
                    gradient: const LinearGradient(colors: [
                      Colors.white,
                      AppTheme.colorF2EEF1
                    ]),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40.r),
                      bottomRight: Radius.circular(40.r),
                    ),
                  ),
                  margin: EdgeInsets.only(top: 46.h),
                  child: Padding(
                    padding: EdgeInsets.only(top: 26.h),
                    child: GestureDetector(
                      onTap: () => context.push(AppRoutes.myRequest),
                      child: Center(
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: AppTheme.black,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            children: [
                              TextSpan(
                                text: 'My Service Request.',
                                style: Theme.of(
                                  context,
                                ).textTheme.labelMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.sp,
                                  color: AppTheme.textPrimaryColor,
                                ),
                              ),
                              TextSpan(
                                text: 'View All',
                                style: Theme.of(
                                  context,
                                ).textTheme.labelMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.sp,
                                  color: AppTheme.primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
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
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/deal_header.webp'),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.pop();
                      },
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () {
                              context.pop();
                            },
                            child: const Icon(Icons.arrow_back, color: Colors.white),
                          ),
                          VerticalDivider(width: 6.w),
                          Text(
                            'Service Providers',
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
                    ),
                    SizedBox(height: 16.h),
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
                                context.push(AppRoutes.searchServiceProviders);
                              },
                              child: TextField(
                                enabled: false,
                                decoration: InputDecoration(
                                  fillColor: Colors.transparent,
                                  hintText: "Search by name or services...",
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
