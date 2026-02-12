import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../network/api_constants.dart';
import '../utils/asset_utils.dart';

class CustomNetworkImage extends StatelessWidget {
  final double height;
  final double width;
  final String? imageUrl;
  final bool isCircular;
  final BoxFit? boxFit;

  const CustomNetworkImage({
    required this.height, required this.width, super.key,
    this.imageUrl,
    this.isCircular = false,
    this.boxFit = BoxFit.cover,
  });

  static const String _noDataImage = AppAssets.noImage;

  Widget _buildImage(Widget child) {
    if (isCircular) {
      return ClipOval(child: child);
    }
    return child;
  }

  @override
  Widget build(BuildContext context) {
    var imagePath = '';
    if (imageUrl == null || imageUrl!.isEmpty) {
      return _buildImage(
        Image.asset(_noDataImage, height: height, width: width, fit: boxFit),
      );
    }else{
      if (imageUrl!.contains('https')) {
        imagePath = imageUrl ?? '';
      } else {
        imagePath = '${ApiConstants.s3BucketPathWithoutSlash}$imageUrl';
      }
    }

    return _buildImage(
      ClipRRect(
        borderRadius: BorderRadius.circular(10.r),
        child: Image.network(
          imagePath,
          height: height,
          width: width,
          fit: boxFit,
          errorBuilder: (context, error, stackTrace) => ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: Image.asset(
                _noDataImage,
                height: height,
                width: width,
                fit: boxFit,
              ),
            ),
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return SizedBox(
              height: height,
              width: width,
              child: const Center(
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            );
          },
        ),
      ),
    );
  }
}
