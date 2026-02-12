import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/navigation/app_routers.dart';
import '../../../core/theme/app_theme.dart';
import '../../home/domain/entities/service_category.dart';
import 'service_provider_categories.dart';

Future<void> showCategoryBottomSheet(BuildContext context, List<ServiceCategory> model, String type,) => showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
  ),
  builder: (_) {
    final itemWidth = (MediaQuery.of(context).size.width - (16.r * 2) - (20 * 3)) / 4;
    return SizedBox(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.6,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
          Center(
            child: Text(
              'What are you looking for?',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16.r),
              child: Wrap(
                spacing: 20,
                runSpacing: 20,
                children: List.generate(model.length, (index) => GestureDetector(
                  onTap: () {
                    context.pop();
                    if(type == "service"){
                      context.push(AppRoutes.mySpType, extra: {
                        'name': model[index].name,
                        'categoryId': model[index].id
                      });
                    }else if(type == "market"){
                      context.push(AppRoutes.marketPlaceCategoryList, extra: {
                        'name': model[index].name,
                        'categoryId': model[index].id
                      });
                    }
                  },
                  child: SizedBox(
                    width: itemWidth,
                    child: ServiceProviderCategories(model: model[index]),
                  ),
                ),),),
            ),
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
    );
  },
);
