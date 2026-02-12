import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/app_shimmer.dart';


class StoreListCardShimmer extends StatelessWidget {
  const StoreListCardShimmer({super.key});

  @override
  Widget build(BuildContext context) => Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      child:SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Column(
          children: [
            SizedBox(height: 16.h,),
            _shimmerContainer(),
            SizedBox(height: 16.h,),
            _shimmerContainer(),
            SizedBox(height: 16.h,),
            _shimmerContainer(),
            SizedBox(height: 16.h,),
            _shimmerContainer(),
            SizedBox(height: 16.h,),
            _shimmerContainer(),
            SizedBox(height: 16.h,),
            _shimmerContainer(),
            SizedBox(height: 16.h,),
            _shimmerContainer(),
            SizedBox(height: 16.h,),
            _shimmerContainer(),
            SizedBox(height: 16.h,),
            _shimmerContainer(),
            SizedBox(height: 16.h,),
          ],
        ),
      ),
    );


  Widget _shimmerContainer()=> Row(
    children: [
      SizedBox(height: 16.h,),
      AppShimmerView(
        child: Container(
          height: 98.h,
          width: 98.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
      ),
      SizedBox(width: 6.w),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppShimmerView(
            child: Container(
              alignment: Alignment.center,
              height: 6.h,
              width: 130.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),

              ),
            ),
          ),
          SizedBox(height: 6.h),
          AppShimmerView(
            child: Container(
              alignment: Alignment.center,
              height: 6.h,
              width: 150.w,
              decoration: BoxDecoration(

                borderRadius: BorderRadius.circular(50),
              ),
            ),
          ),
          SizedBox(height: 6.h,),
          AppShimmerView(
            child: Container(
              alignment: Alignment.center,
              height: 6.h,
              width: 130.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),

              ),
            ),
          ),
          SizedBox(height: 6.h,),
          AppShimmerView(
            child: Container(
              alignment: Alignment.center,
              height: 26.h,
              width: 100.w,
              decoration: const BoxDecoration(
                // borderRadius: BorderRadius.circular(50),

              ),
            ),
          ),
          SizedBox(height: 6.h,),
          AppShimmerView(
            child: Container(
              alignment: Alignment.center,
              height: 6.h,
              width: 130.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),

              ),
            ),
          ),
        ],
      )


    ],
  );
}
