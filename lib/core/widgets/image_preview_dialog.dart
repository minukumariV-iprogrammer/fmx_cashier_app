import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../network/api_constants.dart';
import 'custom_network_image.dart';

class ImagePreviewDialog extends StatelessWidget {
  final String imageUrl;

  const ImagePreviewDialog({required this.imageUrl, super.key});

  @override
  Widget build(BuildContext context) {
    final image = ApiConstants.s3BucketPathWithoutSlash + imageUrl;

    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 100.r,bottom: 100.r),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CustomNetworkImage(height: 200.h, width: 200.w,imageUrl: image,),
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.red),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}
