import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_network_image.dart';
import '../../home/domain/entities/service_category.dart';

class ServiceProviderCategories extends StatelessWidget {
  final ServiceCategory model;
  final bool? isLocalAsset;
  const ServiceProviderCategories({required this.model, super.key,this.isLocalAsset = false});

  @override
  Widget build(BuildContext context) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10.sp),
          child: (isLocalAsset == true)?Image.asset(model.logo ??'', height: 74.h,width: 74.h,):CustomNetworkImage(
            height: 74.h,
            width: 74.w,
            imageUrl: model.logo,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          model.name ?? '',
          maxLines: 2,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            fontSize: 11.sp,
            color: AppTheme.textPrimaryColor,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
}
