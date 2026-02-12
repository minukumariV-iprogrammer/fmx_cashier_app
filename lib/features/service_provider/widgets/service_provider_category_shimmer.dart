import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/widgets/app_shimmer.dart';

class ServiceProviderCategoryShimmer extends StatelessWidget {
  const ServiceProviderCategoryShimmer({super.key});

  @override
  Widget build(BuildContext context) => Column(
      children: [
        GridView.builder(
          padding: EdgeInsets.symmetric(horizontal: 17.w),
          shrinkWrap: true,
          itemCount: 8,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 20,
            mainAxisSpacing: 30,
            mainAxisExtent: 80.h,
          ),
          itemBuilder: (BuildContext context, int index) => AppShimmerView(
             child: Container(),
           ),
        )
      ],
    );
}
