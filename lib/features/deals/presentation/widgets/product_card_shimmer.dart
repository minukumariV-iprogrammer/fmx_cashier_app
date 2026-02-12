import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/app_shimmer.dart';


class ProductCardShimmer extends StatelessWidget {
  const ProductCardShimmer({super.key});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      _shimmerMain(),
    ],
  );

  Widget _shimmerMain()=> Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          Row(
            children: [
              _shimmerContainer(),
              SizedBox(width: 12.w),
              _shimmerContainer(),
            ],
          ),
          SizedBox(height: 20.h,),
          Row(
            children: [
              _shimmerContainer(),
              SizedBox(width: 12.w),
              _shimmerContainer(),
            ],
          ),
        ],
      ),
    );

  Widget _shimmerContainer()=> Column(
    children: [
      SizedBox(height: 16.h,),
      AppShimmerView(
        child: Container(
          height: 173.h,
          width: 173.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
      ),
      SizedBox(height: 6.h),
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
  );
}
