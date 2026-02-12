import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';

class StoreBrandSpotlightWidget extends StatelessWidget {
  final List<String> brands;

  const StoreBrandSpotlightWidget({
    required this.brands, super.key,
  });

  @override
  Widget build(BuildContext context) {
    if(brands.isEmpty){
      return const SizedBox.shrink();
    }
    else {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                'Brands in Spotlight',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.color333333,
                ),
              ),
            ),
            SizedBox(height: 8.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    color: const Color(0xFFE6EBF6),
                    padding: EdgeInsets.zero,
                    child: Wrap(
                      children: brands.map((brand) => _cardItemWidget(context, brand)).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
  }


  Widget _cardItemWidget(BuildContext context, String brandName) {
    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth = (screenWidth - 32.w) / 3; // 3 items per row (adjust as needed)

    return Container(
      width: itemWidth,
      height: 50.h, // fixed height to keep grid aligned
      decoration: const BoxDecoration(
        color: Color(0xFFE6EBF6),
        border: Border(
          right: BorderSide(color: Colors.white),
          bottom: BorderSide(color: Colors.white),
        ),
      ),
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Text(
        brandName,
        textAlign: TextAlign.center,
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          fontSize: 10.sp,
          fontWeight: FontWeight.w600,
          color: AppTheme.color333333,
        ),
      ),
    );
  }
}