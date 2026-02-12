import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/di/service_locator.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../core/constants/constant.dart';
import '../../../dashboard/cubit/bottom_nav_cubit.dart';
import '../../domain/entities/category_nav_entity.dart';
import '../cubit/categories/product_categories_cubit.dart';
import 'category_item.dart';
import 'category_more_item.dart';
import 'model_bottom_sheet.dart';

class ProductCategoriesView extends StatelessWidget {
  const ProductCategoriesView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<ProductCategoriesCubit>(
      create: (_) => sl<ProductCategoriesCubit>(),
      child: const ProductCategoriesWidget(),
    );
}

class ProductCategoriesWidget extends StatelessWidget {
  const ProductCategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
      valueListenable: sl<ValueNotifier<int>>(instanceName: Constant.cityChangeNotifier),
      builder: (context, value, child) {
       context.read<ProductCategoriesCubit>().fetchProductCategories();
        return BlocBuilder<ProductCategoriesCubit, ProductCategoriesState>(
          builder: (context, state) {
            if (state is ProductCategoriesLoading) {
              return const CategoriesShimmer();
            } else if (state is ProductCategoriesLoaded) {
              return _categoryGridView(context,state);
            } else if (state is ProductDetailsError) {
              return const SizedBox.shrink();
            }
            return const SizedBox.shrink();
          },
        );
      }
    );
}

Widget _categoryGridView(BuildContext context,ProductCategoriesLoaded state) {
  final categories = state.productCategories ?? [];
  const maxItems = 8;
  final showMore = categories.length >= maxItems;
  final displayCount = showMore ? maxItems : categories.length;
  final itemWidth = (MediaQuery.of(context).size.width - (17.w * 2) - (20.r * 3)) / 4;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Visibility(
        visible: categories.isNotEmpty,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'What are you looking for ?',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.textPrimaryColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              InkWell(
                onTap: () {
                  showModelBottomSheet(context, categories, "product").then((value) {
                    if (value as CategoryNavEntity != null) {
                      if(context.mounted){
                        context.read<BottomNavCubit>().navigateToFaydaStore(2, value.category.id ?? "",value.categoryIndex);
                      }
                    }
                  });
                },
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Image.asset('assets/images/right_arrow.webp', height: 18.h),
                ),
              ),
            ],
          ),
        ),
      ),
      SizedBox(
       height: categories.isNotEmpty == true ? 10.h : 0,
     ),
     Padding(
       padding: EdgeInsets.symmetric(horizontal: 17.w),
       child: Wrap(
           spacing: 20.r,
           runSpacing: 20.r,
           children: List.generate(displayCount, (index) {

        if (showMore && index == displayCount - 1) {
          return SizedBox(
            width: itemWidth,
            child: InkWell(
              onTap: () {
                showModelBottomSheet(context, categories, "product").then((value) {
                  if (value as CategoryNavEntity != null) {
                    if (context.mounted) {
                      context.read<BottomNavCubit>().navigateToFaydaStore(2, value.category.id ?? "", value.categoryIndex);
                    }
                  }
                });
              },
              child: const MorecategoryItem(),
            ),);
        }
        return SizedBox(
          width: itemWidth,
          child: InkWell(
            onTap: () {
              context.read<BottomNavCubit>().navigateToFaydaStore(2, categories[index].id ?? "", index,);
            },
            child: CategoryItem(categories[index], index),
          ),
        );
           }),
         ),
     )
    ],
  );
}