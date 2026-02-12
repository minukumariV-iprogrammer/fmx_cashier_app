import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../network/api_constants.dart';

class ImageGridView extends StatelessWidget {
  final List<String> images;

  const ImageGridView({required this.images, super.key});

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 100.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        itemBuilder: (context, index) => Padding(
            padding: EdgeInsets.only(right: 8.w, top: 10.h),
            child: Container(
              height: 90.h,
              width: 90.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(5.r),
                border: Border.all(color: Colors.grey),
              ),
              child: Padding(
                padding: EdgeInsets.all(2.r),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5.r),
                  child: Image.network(
                    '${ApiConstants.s3BucketPathWithoutSlash}${images[index]}',
                    width: 70.w,
                    height: 70.h,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
      ),
    );
  }
}
