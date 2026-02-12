import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../../domain/entities/fayda_store_entity.dart';

class FaydaStoreCardWidget extends StatelessWidget {
  final FaydaStoreEntity faydaStoreEntity; 
  const FaydaStoreCardWidget({required this.faydaStoreEntity, super.key});

  @override
  Widget build(BuildContext context) {
    final displayItemCount = faydaStoreEntity.types.length > 2 ? 3 : faydaStoreEntity.types.length;
    return InkWell(
      onTap: () {
        context.pushNamed(
          AppRoutes.storeDetails,
          pathParameters: {'storeId': faydaStoreEntity.faydaStoreId},
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 9.h, horizontal: 10.w),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: const Color(0xFFE5E5E5)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha:0.1), // 10%
              offset: const Offset(2, 4),
              blurRadius: 6,
            ),
          ],
        ),
        width: double.infinity,
        child: Row(
          children: [
            Container(
              height: 98.h,
              width: 98.h,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),
                  boxShadow: [BoxShadow(
                    color: Colors.black.withValues(alpha:0.1), // 10%
                    offset: const Offset(2, 4),
                    blurRadius: 6,
                  )]
              ),
              child: CustomNetworkImage(
                height: 98.h,
                width: 98.h,
                imageUrl: faydaStoreEntity.storeImage,
              ),
            ),
            SizedBox(width: 9.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          faydaStoreEntity.storeName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: AppTheme.textPrimaryColor,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Image.asset(
                        'assets/images/tag.webp',
                        width: 39.w,
                        height: 20.w,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  SizedBox(
                    height: 20.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: displayItemCount,
                      itemBuilder: (context, index) {
                        if (index == 2 && faydaStoreEntity.types.length > 2) {
                          final remainingCount = faydaStoreEntity.types.length - 2;
                          return Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 2.h,
                              horizontal: 6.w,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100.r),
                              color: AppTheme.colorF2F2F2,
                            ),
                            child: Center(
                              child: Text(
                                "+ $remainingCount",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                  color: AppTheme.color1A1A1A,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          );
                        }

                        return Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 2.h,
                            horizontal: 6.w,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100.r),
                            color: AppTheme.colorF2F2F2,
                          ),
                          child: Center(
                            child: Text(
                              faydaStoreEntity.types[index], // Use data from your list
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: AppTheme.color1A1A1A,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(width: 8.w),
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        "assets/images/store_location.webp",
                        color: AppTheme.color888888,
                        height: 13.h,
                        width: 13.w,
                      ),
                      SizedBox(width: 3.w),
                      Flexible(
                        child: Text(
                          faydaStoreEntity.location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: AppTheme.color4D4D4D,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        "assets/images/deal_tag.webp",
                        height: 10.h,
                        width: 11.45.w,
                        color: AppTheme.color888888,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        "${faydaStoreEntity.activeDealCount} Active Deals",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: AppTheme.color4D4D4D,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        faydaStoreEntity.isOpen ? "Open" : "Closed",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: faydaStoreEntity.isOpen ? AppTheme.color407BFF : AppTheme.colorB71D18,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Container(
                        height: 15.h,
                        width: 5.w,
                        decoration: const BoxDecoration(
                          color: AppTheme.greyText,
                          shape: BoxShape.circle,
                        ),
                        margin: EdgeInsets.symmetric(horizontal: 4.w),
                      ),
                      Text(
                        "Closes ${faydaStoreEntity.closeTime}",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: AppTheme.textPrimaryColor,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
