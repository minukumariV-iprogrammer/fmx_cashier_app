import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/category_nav_entity.dart';
import '../../domain/entities/service_category.dart';
import 'category_item.dart';
import 'service_item.dart';

Future<void> showModelBottomSheet(BuildContext context, List<ServiceCategory> model,String type) => showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (_) => SizedBox(
        height: MediaQuery.of(context).size.height * 0.7,
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                SizedBox(height: 16.h),
                Center(
                  child: Container(
                    height: 4.h,
                    width: 113.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.r),
                      color: AppTheme.color4D4D4D,
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  type == "product" ? 'What are you looking for?' :
                      type == "product_catalog" ? "Product Catalog" : 'Services',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.textPrimaryColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 8.h),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewPadding.bottom),
                      child: Padding(
                        padding: EdgeInsets.all(16.0.r),
                        child: Wrap(
                          spacing: 12.w,
                          runSpacing: 12.h,
                          children: List.generate(model.length, (index) => type == "product" || type == "product_catalog"
                                ? InkWell(
                                onTap: () {
                                  if (type == "product_catalog") {

                                  }else{
                                    context.pop(CategoryNavEntity(model[index],index));
                                  }
                                },
                                child: CategoryItem(model[index],index))
                                : InkWell(
                                onTap: () {
                                 context.pop();
                                 context.push(AppRoutes.mySpType, extra: {
                                   'name': model[index].name,
                                   'categoryId': model[index].id,
                                 });
                                },
                                child: ServiceItem(service: model[index]))),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
  );