import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/app_shimmer.dart';


class ProductDetailShimmer extends StatelessWidget {
  const ProductDetailShimmer({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: Column(
        children: [
          _shimmerContainer(),
        ],
      ),
    );



  Widget _shimmerContainer()=> Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h,),
          AppShimmerView(
            child: Container(
              height: 390.h,
              width: 390.w,
              margin: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppShimmerView(
                child: Container(
                  alignment: Alignment.center,
                  height: 16.h,
                  width: 220.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),

                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          AppShimmerView(
            child: Container(
              alignment: Alignment.center,
              height: 16.h,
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
              height: 16.h,
              width: 130.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),

              ),
            ),
          ),
          SizedBox(height: 16.h,),
          AppShimmerView(
            child: Container(
              alignment: Alignment.center,
              height: 46.h,
              width: 100.w,
              decoration: const BoxDecoration(
                // borderRadius: BorderRadius.circular(50),

              ),
            ),
          ),
          SizedBox(height: 16.h,),
          AppShimmerView(
            child: Container(
              alignment: Alignment.center,
              height: 16.h,
              width: 130.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),

              ),
            ),
          ),
          SizedBox(height: 36.h,),
          AppShimmerView(
            child: Container(
              alignment: Alignment.center,
              height: 16.h,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),

              ),
            ),
          ),
          SizedBox(height: 36.h,),
          AppShimmerView(
            child: Container(
              alignment: Alignment.center,
              height: 16.h,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),

              ),
            ),
          ),
          SizedBox(height: 36.h,),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppShimmerView(
                child: Container(
                  alignment: Alignment.center,
                  height: 30.h,
                  width: 30.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),

                  ),
                ),
              ),
              SizedBox(width: 20.w,),
              AppShimmerView(
                child: Container(
                  alignment: Alignment.center,
                  height: 30.h,
                  width: 30.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),

                  ),
                ),
              ),
              const Spacer(),
              AppShimmerView(
                child: Container(
                  alignment: Alignment.center,
                  height: 30.h,
                  width: 70.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),

                  ),
                ),
              ),
            ],
          )

        ],
      ),
    );
}
