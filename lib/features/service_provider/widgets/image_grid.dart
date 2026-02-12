import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/network/api_constants.dart';
import '../../../core/widgets/custom_network_image.dart';

class ImageGrid extends StatelessWidget {
  final List<String> imagePaths;

  const ImageGrid({
    required this.imagePaths, super.key,
  })  : assert(imagePaths.length <= 6, 'Maximum 6 images allowed');

  @override
  Widget build(BuildContext context) {
    // Safely fill the image list to always have 6 items
    final paddedImages = List<String>.from(imagePaths);
    while (paddedImages.length < 6) {
      paddedImages.add(''); // empty placeholders
    }

    return Row(
      children: [
        _buildTallImage(context, paddedImages[0]),
        SizedBox(width: 8.w),
        Column(
          children: [
            _buildShortImage(context, paddedImages[1]),
            SizedBox(height: 9.h),
            _buildShortImage(context, paddedImages[2]),
          ],
        ),
        SizedBox(width: 8.w),
        _buildTallImage(context, paddedImages[3]),
        SizedBox(width: 8.w),
        Column(
          children: [
            _buildShortImage(context, paddedImages[4]),
            SizedBox(height: 9.h),
            _buildShortImage(context, paddedImages[5]),
          ],
        ),
      ],
    );
  }

  Widget _buildTallImage(BuildContext context, String path) {
    if (path.isEmpty) {
      return SizedBox(height: 150.h, width: 81.w); // placeholder
    }

    return GestureDetector(
      onTap: () {
        final index = imagePaths.indexOf(path);
        _showImageDialog(context, imagePaths, index);
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: CustomNetworkImage(
          imageUrl: '${ApiConstants.s3BucketPathWithoutSlash}$path',
          height: 150.h,
          width: 81.w,
          boxFit: BoxFit.fitHeight,
        ),
      ),
    );
  }

  Widget _buildShortImage(BuildContext context, String path) {
    if (path.isEmpty) {
      return SizedBox(height: 70.h, width: 81.w); // placeholder
    }

    return GestureDetector(
      onTap: () {
        final index = imagePaths.indexOf(path);
        _showImageDialog(context, imagePaths, index);
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: CustomNetworkImage(
          imageUrl: '${ApiConstants.s3BucketPathWithoutSlash}$path',
          height: 70.h,
          width: 81.w,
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
