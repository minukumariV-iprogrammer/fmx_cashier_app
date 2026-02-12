import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/network/api_constants.dart';

class RecentPhotosWidget extends StatelessWidget {
  final List<String> imageUrls;

  const RecentPhotosWidget({
    required this.imageUrls, super.key,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveImageUrls =
    imageUrls.length > 6 ? imageUrls.sublist(0, 6) : imageUrls;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              'Recent Photos',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                // Replace with your actual color
                color: Colors.black, // Assuming AppTheme.color333333 is black
              ),
            ),
          ),
          SizedBox(height: 8.h),
          if (effectiveImageUrls.isEmpty)
            Container(
              height: 100.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Center(
                child: Text(
                  'No photos to display.',
                  style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                ),
              ),
            )
          else
            SizedBox(
              height: 150.h,
              child: Row(
                //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Visibility(
                    visible: effectiveImageUrls.isNotEmpty,
                    child: _buildImage(
                      context: context,
                      imageUrl: effectiveImageUrls.isNotEmpty ? effectiveImageUrls[0] : '',
                      width: 81.w,
                      height: 150.h,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Visibility(
                    visible: effectiveImageUrls.length > 1,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Visibility(
                          visible: effectiveImageUrls.length > 1,
                          child: _buildImage(
                            context: context,
                            imageUrl: effectiveImageUrls.length > 1 ? effectiveImageUrls[1] : '',
                            width: 81.w,
                            height: 70.h,
                          ),
                        ),
                        Visibility(
                          visible: effectiveImageUrls.length > 2,
                          child: _buildImage(
                            context: context,
                            imageUrl: effectiveImageUrls.length > 2 ? effectiveImageUrls[2] : '',
                            width: 81.w,
                            height: 70.h,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Visibility(
                    visible: effectiveImageUrls.length > 3,
                    child: _buildImage(
                      context: context,
                      imageUrl: effectiveImageUrls.length > 3 ? effectiveImageUrls[3] : '',
                      width: 81.w,
                      height: 150.h,
                    ),
                  ),
                  SizedBox(width: 8.w),

                  Visibility(
                    visible: effectiveImageUrls.length > 4,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Visibility(
                          visible: effectiveImageUrls.length > 4,
                          child: _buildImage(
                            context: context,
                            imageUrl: effectiveImageUrls.length > 4 ? effectiveImageUrls[4] : '',
                            width: 81.w,
                            height: 70.h,
                          ),
                        ),
                        Visibility(
                          visible: effectiveImageUrls.length > 5,
                          child: _buildImage(
                            context: context,
                            imageUrl: effectiveImageUrls.length > 5 ? effectiveImageUrls[5] : '',
                            width: 81.w,
                            height: 70.h,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
        ],
      ),
    );
  }

  Widget _buildImage({
    required BuildContext context,
    required String imageUrl,
    required double width,
    required double height,
  }) {
    if (imageUrl.isEmpty) {
      return SizedBox(width: width, height: height);
    }

    // Wrap the image with a GestureDetector to handle taps
    return GestureDetector(
      onTap: () {
        final index = imageUrls.indexOf(imageUrl);
        _showImageDialog(context, imageUrls, index);
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: CachedNetworkImage(
          imageUrl: ApiConstants.s3BucketPathWithoutSlash + imageUrl,
          fit: BoxFit.cover,
          width: width,
          height: height,
          placeholder: (context, url) => Container(
            color: Colors.grey[200],
            child: const Center(
              child: CircularProgressIndicator(
                strokeWidth: 2.0,
                color: Colors.grey,
              ),
            ),
          ),
          errorWidget: (context, url, error) => Container(
            color: Colors.grey[200],
            child: const Icon(
              Icons.error_outline,
              color: Colors.grey,
            ),
          ),
        ),
      ),
    );
  }

  void _showImageDialog(BuildContext context, List<String> imageUrls, int initialIndex) {
    int currentIndex = initialIndex;

    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.60), // semi-transparent dark overlay
      builder: (BuildContext context) {
        PageController pageController = PageController(initialPage: currentIndex);

        return StatefulBuilder(
          builder: (context, setState) => Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: EdgeInsets.zero, // fullscreen
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Center(
                    child: SizedBox(
                      height: 400.h,
                      child: PageView.builder(
                        controller: pageController,
                        itemCount: imageUrls.length,
                        onPageChanged: (index) => setState(() => currentIndex = index),
                        itemBuilder: (context, index) => CachedNetworkImage(
                            imageUrl:
                            ApiConstants.s3BucketPathWithoutSlash + imageUrls[index],
                            fit: BoxFit.fill,
                            placeholder: (context, url) => const Center(
                              child: CircularProgressIndicator(color: Colors.white),
                            ),
                            errorWidget: (context, url, error) => const Center(
                              child: Icon(Icons.error_outline, color: Colors.white),
                            ),
                          ),
                      ),
                    ),
                  ),
                  if (currentIndex > 0)
                    Positioned(
                      left: 16.w,
                      child: CircleAvatar(
                        backgroundColor: Colors.black.withOpacity(0.4),
                        radius: 22.r,
                        child: IconButton(
                          icon: Icon(Icons.arrow_back_ios_new,
                              color: Colors.white, size: 18.sp),
                          onPressed: () {
                            if (currentIndex > 0) {
                              pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                        ),
                      ),
                    ),
                  if (currentIndex < imageUrls.length - 1)
                    Positioned(
                      right: 16.w,
                      child: CircleAvatar(
                        backgroundColor: Colors.black.withOpacity(0.4),
                        radius: 22.r,
                        child: IconButton(
                          icon: Icon(Icons.arrow_forward_ios,
                              color: Colors.white, size: 18.sp),
                          onPressed: () {
                            if (currentIndex < imageUrls.length - 1) {
                              pageController.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                        ),
                      ),
                    ),
                  Positioned(
                    top: 40.h,
                    right: 16.w,
                    child: CircleAvatar(
                      backgroundColor: Colors.black.withOpacity(0.4),
                      radius: 22.r,
                      child: IconButton(
                        icon: const Icon(Icons.close, color: Colors.white, size: 22),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 24.h,
                    child: Text(
                      '${currentIndex + 1} / ${imageUrls.length}',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        );
      },
    );
  }
}