
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/di/service_locator.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../core/constants/constant.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../service_provider/data/models/sp_category_model.dart';
import '../cubit/service_category/service_categories_cubit.dart';
import 'category_more_item.dart';
import 'model_bottom_sheet.dart';
import 'service_item.dart';
import 'service_more_item.dart';


class ServicesView extends StatelessWidget {
  const ServicesView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<ServiceCategoriesCubit>(
      create: (context) => sl<ServiceCategoriesCubit>()..fetchCategories(),
      child: const ServicesWidget(),
    );
}

class ServicesWidget extends StatelessWidget {
  const ServicesWidget({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
      valueListenable: sl<ValueNotifier<int>>(instanceName: Constant.cityChangeNotifier),
      builder: (context, value, child) {
        context.read<ServiceCategoriesCubit>().fetchCategories();
        return BlocBuilder<ServiceCategoriesCubit, ServiceCategoriesState>(
        builder: (context, state) {
            if (state is ServiceProviderCategoriesLoading) {
              return const ServicesShimmer();
            } else if (state is ServiceProviderCategoriesLoaded) {
              if (state.spCategoryModel.isEmpty) {
                return const SizedBox.shrink();
              }
              else{
                var tempList = <SPCategoryModel>[];
                // tempList = state.spCategoryModel.length > 8 ? state.spCategoryModel.sublist(0, 8) : state.spCategoryModel;

                final categories = state.spCategoryModel;
                const maxItems = 8;

                            // show More only when items are more than 7
                final showMore = categories.length > maxItems - 1;

                    // total widgets to render
                final displayCount = showMore ? maxItems : categories.length;
                final fullList = categories;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'SERVICES',
                            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: AppTheme.textPrimaryColor,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              showModelBottomSheet(context, fullList, "service");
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
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 12.w,
                            runSpacing: 12.h,
                            children: List.generate(displayCount, (index) {
                              /// LAST ITEM → MORE
                              if (showMore && index == maxItems - 1) {
                                return InkWell(
                                  onTap: () {
                                    showModelBottomSheet(context, categories, "service");
                                  },
                                  child: const ServiceMorecategoryItem(),
                                );
                              }

                              final service = categories[index];

                              return InkWell(
                                onTap: () {
                                  context.push(
                                    AppRoutes.mySpType,
                                    extra: {
                                      'name': service.name,
                                      'categoryId': service.id,
                                    },
                                  );
                                },
                                child: ServiceItem(service: service),
                              );
                            }),
                          ),

                        ],
                      ),
                    ),
                  ],
                );
              }
            } else if (state is ServiceCategoriesDetailsError) {
              return const SizedBox.shrink();
            }
            return const SizedBox.shrink();
          },
        );
      }
    );
}