import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../../../home/domain/entities/service_category.dart';
import '../../../home/presentation/cubit/categories/product_categories_cubit.dart';
import '../../../home/presentation/widgets/banner_bottom_indicator_view.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../../domain/entities/fayda_store_entity.dart';
import '../bloc/fayda_store/fayda_store_bloc.dart';
import '../widgets/search_header_widget.dart';
import '../widgets/store_list_card_shimmer.dart';

class FaydaStorePageView extends StatelessWidget {
  final String? categoryId;
  final int? categoryIdIndex;

  const FaydaStorePageView({super.key, this.categoryId,this.categoryIdIndex});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
      providers: [
        BlocProvider<FaydaStoreBloc>(create: (_) => sl<FaydaStoreBloc>()),
        BlocProvider(create: (context) => sl<ProductCategoriesCubit>()..fetchProductCategories()),
      ],
      child: FaydaStorePage(categoryId: categoryId,categoryIdIndex: categoryIdIndex,),
    );
}

class FaydaStorePage extends StatefulWidget {
  final String? categoryId;
  final int? categoryIdIndex;
  const FaydaStorePage({super.key, this.categoryId,this.categoryIdIndex});

  @override
  State<FaydaStorePage> createState() => _FaydaStorePageState();
}

class _FaydaStorePageState extends State<FaydaStorePage> with SingleTickerProviderStateMixin {
  String _categoryId = "all_id";
  int _categoryIdIndex = 0;
  final _scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    if(widget.categoryId != null){
      _categoryId = widget.categoryId!;
      _categoryIdIndex = widget.categoryIdIndex ?? 0;
    }
    context.read<FaydaStoreBloc>().add(FetchFaydaStoreList(_categoryId, _categoryIdIndex));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<FaydaStoreBloc>().add(FetchMoreFaydaStoreList(_categoryId, _categoryIdIndex));
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      controller: _scrollController,
      child: Column(
        children: [
          SearchHeader(title: "Stores", isFilter: false),
          const BannerBottomIndicatorView(forPage: Constant.bannerFaydaStoreP1,),
          SizedBox(height: 16.h),
          BlocBuilder<FaydaStoreBloc, FaydaStoreState>(
            builder: (context, state) {
              // Only show category section if stores list is not empty
              if (state is FaydaStoreLoadedState && state.faydaStores.isNotEmpty) {
                return Column(
                  children: [
                    _selectProductCategory(context),
                    SizedBox(height: 16.h),
                  ],
                );
              }
              // Don't show category section if stores are empty or still loading
              return const SizedBox.shrink();
            },
          ),
          _list(context),
          SizedBox(height: 16.h),
          const NeedHelpCard(),
          SizedBox(height: 16.h),
          const AppFooter(),
          SizedBox(height: MediaQuery.viewPaddingOf(context).bottom + 80.h),
        ],
      ),
    );

  Widget _selectProductCategory(BuildContext context) => BlocBuilder<ProductCategoriesCubit, ProductCategoriesState>(
      builder: (context, productState) {
        if (productState is ProductCategoriesLoading) {
          return SizedBox(height: 26.h, child: const Center(child: Text("Loading filters...")));
        }

        if (productState is ProductCategoriesLoaded) {
          final categories = <ServiceCategory>[
            ServiceCategory(
                id: "all_id", name: "All", logo: "assets/images/all_category.webp"),
            ...productState.productCategories,
          ];

          return BlocBuilder<FaydaStoreBloc, FaydaStoreState>(
            builder: (context, state) => SizedBox(
                height: 32.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  itemCount: categories.length,
                  separatorBuilder: (_, e) => SizedBox(width: 6.w),
                  itemBuilder: (context, index) {
                    final isSelected = state.selectedCategoryIndex == index;
                    return InkWell(
                      onTap: () {
                        _categoryIdIndex = index;
                        _categoryId = categories[index].id ?? "";
                        context.read<FaydaStoreBloc>().add(SelectCategoryFilterEvent(
                            index,
                            categories[index].id ?? ""));
                      },
                      child: Container(
                        padding: EdgeInsets.only(
                          top: 3.h,
                          bottom: 3.w,
                          left: 3.w,
                          right: 10.w,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? AppTheme.primaryColor : AppTheme
                              .white,
                          border: Border.all(
                            color: isSelected
                                ? AppTheme.primaryColor
                                : AppTheme.colorD3E1F4,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            categories[index].id == "all_id"
                            ? Image.asset(
                              categories[index].logo ?? "",
                              height: 20.h,
                              width: 20.w,

                            )
                            : CustomNetworkImage(
                              height: 20.h,
                              width: 20.w,
                              isCircular: true,
                              imageUrl: categories[index].logo,
                            ),
                            SizedBox(width: 3.h),
                            Text(
                              categories[index].name?.capitalize() ?? "",
                              style: Theme
                                  .of(context)
                                  .textTheme
                                  .labelMedium
                                  ?.copyWith(
                                color: isSelected
                                    ? AppTheme.white
                                    : AppTheme.color233038,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          );
        }
        if(productState is ProductDetailsError){
          ToastUtils.showErrorToast(message: productState.message);
          return const SizedBox.shrink();
        }
        return const SizedBox.shrink();
      },
    );

  Widget _list(BuildContext context) => BlocBuilder<FaydaStoreBloc, FaydaStoreState>(
      builder: (context, state) {
        if(state is FaydaStoreLoadingState){
          return const Center(child: StoreListCardShimmer());
        }else if(state is FaydaStoreLoadedState){
          if(state.faydaStores.isEmpty){
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppAssets.empty,
                    height: 100.h,
                    width: 100.w,
                  ),
                  SizedBox(height: 16.h),
                  Text('No Stores Exist',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.textBlack,
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                    ),
                  ),
                  //SizedBox(height: 16.h),
                ],
              ),
            );
          }
          else{
            return Padding(
            padding: EdgeInsets.only(left: 16.w, right: 16.w),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: state.faydaStores.length,
              itemBuilder: (context, productIndex) => _storeCard(state.faydaStores[productIndex]),
              separatorBuilder: (context, index) => SizedBox(height: 10.w),
            ),
          );
          }
        }else if(state is FaydaStoreError){
          return const SizedBox.shrink();
        }
        return const SizedBox.shrink();
      },
    );

  Widget _storeCard(FaydaStoreEntity faydaStoreEntity) {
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
                          faydaStoreEntity.storeName.capitalize(),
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
                              faydaStoreEntity.types[index].capitalize(), // Use data from your list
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
                          faydaStoreEntity.location.capitalize(),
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
                          color: AppTheme.primaryDarkColor,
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
