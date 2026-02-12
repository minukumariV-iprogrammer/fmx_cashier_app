import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/di/service_locator.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../core/constants/constant.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/utils/helper.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../classified_ads/domain/entities/job_ad.dart';
import '../cubit/jobs/jobs_cubit.dart';

class ClassifiedAdsView extends StatelessWidget {
  const ClassifiedAdsView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<JobsCubit>(
      create: (_) => sl<JobsCubit>(),
      child: const ClassifiedJobsWidget(),
    );
}

class ClassifiedJobsWidget extends StatelessWidget {
  const ClassifiedJobsWidget({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
      valueListenable: sl<ValueNotifier<int>>(instanceName: Constant.cityChangeNotifier),
      builder: (context, value, child) {
        context.read<JobsCubit>().getJobs();
        return BlocBuilder<JobsCubit, JobsState>(
          builder: (context, state) {
            if (state is JobsLoadingState) {
              return Center(child: _classifiedAddsShimmer());
            } else if (state is JobsSuccessState) {
              if(state.upComingJobs.isEmpty){
                return const SizedBox.shrink();
              }else {
                return Container(
                  padding: EdgeInsets.only(left: 16.w, top: 18.h),
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFF4FEE6),
                        Color(0xFFFFFFFF)
                      ],
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                    ),
                    // borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "CLASSIFIED ADs",
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: AppTheme.textPrimaryColor,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 13.h),
                      Text(
                        "Looking for Work? Get Hired Nearby!",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: AppTheme.textPrimaryColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        "Search local jobs quickly with FaydaMX",
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: AppTheme.textPrimaryColor,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        height: Platform.isIOS ? 170.h : 180.h,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.upComingJobs.length,
                          separatorBuilder: (_, e) => SizedBox(width: 0.h),
                          itemBuilder: (context, index) {
                            final item =
                            state.upComingJobs[index];
                            return InkWell(
                                onTap: (){
                                  context.push(AppRoutes.classifiedAds);
                                },
                                child: _adsItem(context: context, item: item));
                          },
                        ),
                      ),
                      SizedBox(height: 12.h),
                      InkWell(
                        onTap: () {
                          context.push(AppRoutes.classifiedAds);
                        },
                        child: Row(
                          children: [
                            Text(
                              "Explore and get match",
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: AppTheme.primaryColor,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(width: 4.w),
                            Image.asset(
                              'assets/images/right_arrow.webp',
                              height: 14.h,
                              width: 14.w,
                              color: const Color(0xFF0040B8),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 18.h),
                    ],
                  ),
                );
              }
            } else if (state is JobsErrorState) {
              return const SizedBox.shrink();
            }
            return const SizedBox.shrink();
          },
        );
      }
    );

  Widget _adsItem({
    required BuildContext context,
    required JobAd item,
  }) => Container(
      width: Platform.isIOS ? 222.h : 216.h,
      height: Platform.isIOS ? 176.h : 186.h,
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
      margin: EdgeInsets.only(right: 12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            offset: Offset(0, 4),
            blurRadius: 8,
          ),
        ],
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            item.title.capitalize(),
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
            maxLines: 2,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.textPrimaryColor,
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
              height: 1.3,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            item.description.capitalize(),
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
            maxLines: 2,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppTheme.textPrimaryColor,
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              height: 1.2,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            item.location.capitalize(),
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
            maxLines: 2,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.textColor,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              height: 1.2,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            Helper.formatToMonthlyAmount(item.salary ?? 0),
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
            maxLines: 2,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.textPrimaryColor,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              height: 1.2,
            ),
          ),
          const Spacer(),
          Container(
            margin: EdgeInsets.only(right: 6.w),
            padding: EdgeInsets.symmetric(
              horizontal: 8.w,
              vertical: 4.h,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50.r),
              color: const Color(0xFFF2F2F2),
            ),
            child: Text(
              item.employmentType.capitalize(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(
                color: AppTheme.color1A1A1A,
                fontSize: 11.sp,
                letterSpacing: 0,
                fontWeight: FontWeight.w400,
                height: 1.2,
              ),
            ),
          )
        ],
      ),
    );


  Widget _classifiedAddsShimmer() => Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFF7F7F7), Color(0xFFF4FEE6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        // borderRadius: BorderRadius.circular(20),
      ),
      margin: EdgeInsets.only(left: 16.w,right: 16.w,top: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h,),
          Container(
            height: 10.h,
            width: 100.w,
            margin: EdgeInsets.only(right: 16.w),
            // padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: AppShimmerView(child: Container()),
          ),
          SizedBox(height: 16.h),
          Container(
            height: 10.h,
            width: 250.w,
            margin: EdgeInsets.only(right: 16.w),
            // padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: AppShimmerView(child: Container()),
          ),
          SizedBox(height: 16.h) ,
          Container(
            height: 10.h,
            width: 150.w,
            margin: EdgeInsets.only(right: 16.w),
            // padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: AppShimmerView(child: Container()),
          ),
          SizedBox(height: 16.h),
          SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(5, (_) => _classifiedAddsWidget()),
            ),
          ),
          SizedBox(height: 16.h),

        ],
      ),
    );

  Widget _classifiedAddsWidget() => Container(
      height: 143.h,
      width: 183.w,
      margin: EdgeInsets.only(right: 16.w),
      // padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: AppShimmerView(child: Container()),
    );
}
