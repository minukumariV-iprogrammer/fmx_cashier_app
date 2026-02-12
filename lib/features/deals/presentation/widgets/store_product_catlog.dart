import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../../../home/domain/entities/service_category.dart';
import '../../../home/presentation/widgets/model_bottom_sheet.dart';
import '../../domain/entities/store_details_entity.dart';

class StoreProductCatalogWidget extends StatelessWidget {
  final List<ProductCatalog> productCatalogList;

  const StoreProductCatalogWidget({
    required this.productCatalogList, super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (productCatalogList.isEmpty) {
      return const SizedBox.shrink();
    }
    else {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    'Product Catalog',
                    style: Theme
                        .of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.color333333,
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    var temp = <ServiceCategory>[];
                    temp = productCatalogList.map((toElement) => ServiceCategory(
                      id: toElement.productId,
                      logo: toElement.productLogo,
                      name: toElement.productName
                    )).toList() ?? [];
                    showModelBottomSheet(context, temp, "product_catalog").then((value) {});
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Image.asset(
                      'assets/images/right_arrow.webp',
                      height: 18.h,
                      width: 18.w,
                      color: AppTheme.color888888,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 12.w,
                  runSpacing: 12.h,
                  children: productCatalogList.map((product) => _cardItemWidget(context, product)).toList(),
                ),
              ],
            )
          ],
        ),
      );
    }
  }
  Widget _cardItemWidget(BuildContext context, ProductCatalog product) => Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomNetworkImage(
          height: 74.h,
          width: 74.h,
          imageUrl: ApiConstants.s3BucketPathWithoutSlash + product.productLogo,
        ),
        SizedBox(height: 4.h),
        Container(
          height: 30.h,
          width: 74.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
          ),
    
          child: Text(
            product.productName.capitalize(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
              color: AppTheme.color333333,
            ),
          ),
        ),
      ],
    );
}