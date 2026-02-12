import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../domain/entities/store_entity.dart';
import 'product_card_widget.dart';

class StoreCardWidget extends StatefulWidget {
  final StoreEntity store;
  const StoreCardWidget({required this.store, super.key});

  @override
  State<StoreCardWidget> createState() => _StoreCardWidgetState();
}

class _StoreCardWidgetState extends State<StoreCardWidget> {
  @override
  Widget build(BuildContext context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            context.pushNamed(
              AppRoutes.storeDetails,
              pathParameters: {'storeId': widget.store.storeId},
            );
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  height: 60.h,
                  width: 60.w,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10.r),
                    child: Image.network(
                      "${ApiConstants.s3BucketPathWithoutSlash}${widget.store.storeImage}",
                      fit: BoxFit.cover,
                      loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                      errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) => Image.asset(
                        'assets/images/no_image.webp',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Container(
                      //   padding: EdgeInsets.symmetric(
                      //     vertical: 2.h,
                      //     horizontal: 6.w,
                      //   ),
                      //   decoration: BoxDecoration(
                      //     color:widget.store.storeTag == "Top Store"?AppTheme.colorEA3C69:widget.store.storeTag =="Fayda Assured"? AppTheme.color407BFF:AppTheme.colorFF6933,
                      //     borderRadius: BorderRadius.circular(10.r),
                      //   ),
                      //   child: Text(
                      //     "${widget.store.storeTag}",
                      //     style: Theme.of(
                      //       context,
                      //     ).textTheme.labelSmall?.copyWith(
                      //       color: AppTheme.white,
                      //       fontSize: 10.sp,
                      //       fontWeight: FontWeight.w400,
                      //     ),
                      //   ),
                      // ),
                      // SizedBox(height: 2.h),
                      Text(
                        widget.store.storeName.capitalize(),
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(
                          context,
                        ).textTheme.labelMedium?.copyWith(
                          color: AppTheme.textBlack,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        widget.store.storeLocation.capitalize(),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(
                          context,
                        ).textTheme.labelMedium?.copyWith(
                          color: AppTheme.color4D4D4D,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Image.asset('assets/images/right_arrow.webp', height: 18.h),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 10.h),
        SizedBox(
          height: 360.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: widget.store.promotions.length,
            itemBuilder: (context, productIndex) => ProductCardWidget(promotions: widget.store.promotions[productIndex]),
            separatorBuilder: (context, index) => SizedBox(width: 16.w),
          ),
        )
      ],
    );


}
