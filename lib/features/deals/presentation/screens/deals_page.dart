import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/di/service_locator.dart';
import '../../../../core/constants/constant.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../../../dashboard/cubit/bottom_nav_cubit.dart';
import '../../../home/domain/entities/service_category.dart';
import '../../../home/presentation/cubit/categories/product_categories_cubit.dart';
import '../../../home/presentation/widgets/banner_bottom_indicator_view.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../../data/data_source/deals_remote_data_source.dart';
import '../bloc/deal/deals_bloc.dart';
import '../bloc/deal/deals_event.dart';
import '../bloc/deal/deals_state.dart';
import '../widgets/product_card_shimmer.dart';
import '../widgets/product_card_widget.dart';
import '../widgets/search_header_widget.dart';
import '../widgets/store_card_widget.dart';

class DealsPageView extends StatelessWidget {
  final int? selectedTabIndex;
  final int? selectedSubTabIndex;
  const DealsPageView({super.key,this.selectedTabIndex = 0 ,this.selectedSubTabIndex});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
  providers: [
    BlocProvider<DealBloc>(create: (_) => sl<DealBloc>()),
    BlocProvider(create: (context) => sl<ProductCategoriesCubit>()..fetchProductCategories()),
  ],
  child: DealsPage(
    selectedTabIndex: selectedTabIndex ?? 0,
    selectedSubTabIndex: selectedSubTabIndex,
  ),
);
}


class DealsPage extends StatefulWidget {
  final int selectedTabIndex;
  final int? selectedSubTabIndex;
  const DealsPage({required this.selectedTabIndex, super.key,this.selectedSubTabIndex});

  @override
  State<DealsPage> createState() => _DealsPageState();
}

class _DealsPageState extends State<DealsPage> with SingleTickerProviderStateMixin,RouteAware {
  final _scrollController = ScrollController();
  String _moduleName = Constant.products;
  String _categoryId = "all_id";
  int _categoryIdIndex = 0;
  int _dealTypeIndex = 0;
  final ScrollController _promotionTabScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

  }
  void _scrollToPromotionTab(int index) {
    if (!_promotionTabScrollController.hasClients) return;

    const double tabWidth = 120; // approximate is OK now
    final double screenWidth = MediaQuery.of(context).size.width;

    final double tabStart = index * tabWidth;
    final double tabEnd = tabStart + tabWidth;

    final double currentOffset = _promotionTabScrollController.offset;
    final double visibleStart = currentOffset;
    final double visibleEnd = currentOffset + screenWidth;

    // If tab is already fully visible → do nothing
    if (tabStart >= visibleStart && tabEnd <= visibleEnd) {
      return;
    }

    // Scroll just enough to bring tab into view
    _promotionTabScrollController.animateTo(
      tabStart.clamp(
        0.0,
        _promotionTabScrollController.position.maxScrollExtent,
      ),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }



  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      routeObserver.subscribe(this, route);
    }
  }


  @override
  void dispose() {
    _scrollController.dispose();
    _promotionTabScrollController.dispose();
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    super.didPopNext();
    final currentState = context.read<DealBloc>().state;
    final sortBy = currentState.selectedSortBy;
    if(_moduleName == Constant.store){
      context.read<DealBloc>().add(FetchStoreWithPromotionsList(Constant.store,_categoryId,_categoryIdIndex));
    }else if(_moduleName == Constant.products){
      if(_dealTypeIndex == 0){
        context.read<DealBloc>().add(FetchPromotionsList(Constant.products,Constant.allDeals,_categoryId,_categoryIdIndex, sortBy: sortBy));
      }else if(_dealTypeIndex == 1){
        context.read<DealBloc>().add(FetchPromotionsList(Constant.products,Constant.hotDeals,_categoryId,_categoryIdIndex, sortBy: sortBy));
      }else if(_dealTypeIndex == 2){
        context.read<DealBloc>().add(FetchPromotionsList(Constant.products,Constant.shopNow,_categoryId,_categoryIdIndex, sortBy: sortBy));
      }else if(_dealTypeIndex == 3){
        context.read<DealBloc>().add(FetchPromotionsList(Constant.products,Constant.newArrivals,_categoryId,_categoryIdIndex, sortBy: sortBy));
      }
    }
  }

  @override
  void didPush() {
    super.didPush();
    context.read<DealBloc>().add(SwitchMainTabEvent(selectedIndex:widget.selectedTabIndex,selectedModuleIndex: widget.selectedSubTabIndex));
  }
  void _onScroll() {
    if (!_isBottom) return;
    
    final currentState = context.read<DealBloc>().state;

    bool shouldLoadMore = false;
    if (_moduleName == Constant.store && currentState is DealStoreLoadedState) {
      shouldLoadMore = !currentState.hasReachedMax && !currentState.isLoadingMore;
    } else if (_moduleName == Constant.products && currentState is PromotionsLoadedState) {
      shouldLoadMore = !currentState.hasReachedMax && !currentState.isLoadingMore;
    }

    if (!shouldLoadMore) return;
    
    final sortBy = currentState.selectedSortBy;
    if(_moduleName == Constant.store){
      context.read<DealBloc>().add(FetchMoreStoreWithPromotionsList(Constant.store,_categoryId,_categoryIdIndex));
    }else if(_moduleName == Constant.products){
      if(_dealTypeIndex == 0){
        context.read<DealBloc>().add(FetchMorePromotionsList(Constant.products,Constant.allDeals,_categoryId,_categoryIdIndex, sortBy: sortBy));
      }else if(_dealTypeIndex == 1){
        context.read<DealBloc>().add(FetchMorePromotionsList(Constant.products,Constant.hotDeals,_categoryId,_categoryIdIndex, sortBy: sortBy));
      }else if(_dealTypeIndex == 2){
        context.read<DealBloc>().add(FetchMorePromotionsList(Constant.products,Constant.shopNow,_categoryId,_categoryIdIndex, sortBy: sortBy));
      }else if(_dealTypeIndex == 3){
        context.read<DealBloc>().add(FetchMorePromotionsList(Constant.products,Constant.newArrivals,_categoryId,_categoryIdIndex, sortBy: sortBy));
      }
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }


  @override
  Widget build(BuildContext context) => BlocBuilder<DealBloc, DealState>(
      builder: (context, state) => SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          controller: _scrollController,
          child: Column(
            children: [
              //SearchHeader(title: "Deals", isFilter: false),
              headerForDeal(),
              SizedBox(height: 16.h),
              _buildTabContent(state),
              const NeedHelpCard(),
              SizedBox(height: 16.h),
              const AppFooter(),
              SizedBox(height: MediaQuery.viewPaddingOf(context).bottom + 80.h),
            ],
          ),
        ),
    );
  Widget _buildTabButton(BuildContext context, String label, int index, bool isSelected) => Expanded(
      child: GestureDetector(
        onTap: () {
          context.read<DealBloc>().add(SwitchMainTabEvent(selectedIndex: index));
          if(index == 0){
            _moduleName = Constant.products;
          }else{
            _moduleName = Constant.store;
          }
        },
        child: Container(
          height: double.infinity,
          decoration: BoxDecoration(
            // The color now correctly depends on the 'isSelected' parameter.
            color: isSelected ? AppTheme.primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(48),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              // The text color also correctly depends on the 'isSelected' parameter.
              color: isSelected ? AppTheme.white : AppTheme.textPrimaryColor,
              fontWeight: FontWeight.w500,
              fontSize: 12.sp,
            ),
          ),
        ),
      ),
    );

  Widget _buildTabContent(DealState state) => state.isStoreSelected
        ? _storesWithPromotionsWidget(context, state)
        : _promotionsOnlyWidget(state);

  Widget _promotionsOnlyWidget(DealState state) {
    int? _lastScrolledIndex;
    if (state.selectedModuleIndex != null &&
        state.selectedModuleIndex != _lastScrolledIndex) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToPromotionTab(state.selectedModuleIndex!);
        _lastScrolledIndex = state.selectedModuleIndex;
      });
    }

    return Column(
      children: [
        const BannerBottomIndicatorView(forPage: Constant.bannerForDealP1,),
        SizedBox(height: 10.h),
        _selectPromotionsModuleTabWidget(context,state),
        SizedBox(height: 16.h),
        _selectProductCategory(context,"promotions"),
        SizedBox(height: 16.h),
        _buildSortByFilterButtons(context, state),
        SizedBox(height: 16.h),
        _productList(state),
      ],
    );}

  Widget _storesWithPromotionsWidget(BuildContext context, DealState state) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BannerBottomIndicatorView(forPage: Constant.bannerForDealP1,),
        SizedBox(height: 16.h),
        _selectProductCategory(context,"stores"),
        SizedBox(height: 16.h),
        _storeWithPromotionsList(context, state),
      ],
    );

  Widget _selectProductCategory(BuildContext context,String type) => BlocBuilder<ProductCategoriesCubit, ProductCategoriesState>(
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

        return BlocBuilder<DealBloc, DealState>(
          builder: (context, dealState) => SizedBox(
            height: 32.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: categories.length,
              separatorBuilder: (_, e) => SizedBox(width: 6.w),
              itemBuilder: (context, index) {
                final isSelected = dealState.selectedCategoryIndex == index;
                return InkWell(
                  onTap: () {
                    _categoryIdIndex = index;
                    _categoryId = categories[index].id ?? "";
                    context.read<DealBloc>().add(SelectCategoryFilterEvent(
                        index,
                        dealState.selectedModuleIndex,
                        categories[index].id ?? "", type));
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

  Widget _productList(DealState state) {
    if (state is DealLoadingState) {
      return const Center(child: ProductCardShimmer());
    } else if (state is PromotionsLoadedState) {
      if(state.promotionsList.isEmpty){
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
              Text('No Products Exist',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.textBlack,
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        );
      }else {
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 173.w,
            mainAxisExtent: 360.h,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 12.h,
          ),
          itemCount: state.promotionsList.length,
          itemBuilder:
              (context, index) =>
              ProductCardWidget(promotions: state.promotionsList[index]),
        );
      }
    } else if (state is DealStoreError) {
      return const SizedBox.shrink();
    } else {
      return const SizedBox.shrink();
    }
  }

  Widget _storeWithPromotionsList(BuildContext context, DealState state) {
    if (state is DealLoadingState) {
      return const Center(child: ProductCardShimmer());
    } else if (state is DealStoreLoadedState) {
      if(state.storesList.isEmpty){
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
              Text('No Store Exist',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.textBlack,
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        );
      }else{
        return Container(
          color: AppTheme.backgroundColor,
          padding: EdgeInsets.symmetric(vertical: 10.w),
          child: ListView.separated(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: state.storesList.length,
            itemBuilder: (context, index) => StoreCardWidget(store: state.storesList[index]),
            separatorBuilder: (context, index) => Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: Divider(thickness: 10.h,color: Colors.white,),
              ),
          ),
        );
      }
    } else if (state is DealStoreError) {
      return const SizedBox.shrink();
    } else {
      return const SizedBox.shrink();
    }
  }

  Widget _selectPromotionsModuleTabWidget(BuildContext context, DealState state) {
    const double tabWidth = 120;
  return Column(
      children: [
        SingleChildScrollView(
          controller: _promotionTabScrollController,
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(CategoryMockedData.categories.length, (index) {
              final isSelected = state.selectedModuleIndex == index;
              final category = CategoryMockedData.categories[index];

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: InkWell(
                  onTap: () {
                    context.read<DealBloc>().add(SwitchModuleTabEvent(index,));
                    _dealTypeIndex = index;
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              category.image,
                              height: 24.h,
                              width: 24.w,
                              errorBuilder: (context, error, stackTrace) => Icon(Icons.category, size: 24.h),
                            ),
                            SizedBox(width: 4.h),
                            Text(
                              category.label,
                              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                color: isSelected
                                    ? AppTheme.primaryColor
                                    : AppTheme.textPrimaryColor,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 2.h,
                        width: 85.w,
                        color: isSelected
                            ? AppTheme.primaryColor
                            : Colors.transparent,
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
        // The bottom divider line.
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          height: 0.5.h,
          width: double.infinity,
          color: AppTheme.greyText,
        ),
      ],
    );}

  Widget _buildSortByFilterButtons(BuildContext context, DealState state) => BlocBuilder<ProductCategoriesCubit, ProductCategoriesState>(
      builder: (context, productState) {
        if (productState is ProductCategoriesLoaded) {
          final categories = <ServiceCategory>[
            ServiceCategory(
                id: "all_id", name: "All", logo: "assets/images/all_category.webp"),
            ...productState.productCategories,
          ];
          final categoryIndex = state.selectedCategoryIndex;
          final currentCategoryId = categoryIndex < categories.length
              ? (categories[categoryIndex].id ?? "all_id")
              : "all_id";

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              children: [
                _buildSortButton(
                  context,
                  "Most Recent",
                  "recent",
                  state.selectedSortBy == "recent",
                  () {
                    context.read<DealBloc>().add(SelectSortByEvent("recent", currentCategoryId));
                  },
                ),
                SizedBox(width: 12.w),
                _buildSortButton(
                  context,
                  "Expiring Soon",
                  "expiring_soon",
                  state.selectedSortBy == "expiring_soon",
                  () {
                    context.read<DealBloc>().add(SelectSortByEvent("expiring_soon", currentCategoryId));
                  },
                ),
                SizedBox(width: 12.w),
                _buildSortButton(
                  context,
                  "Most Popular",
                  "popular",
                  state.selectedSortBy == "popular",
                  () {
                    context.read<DealBloc>().add(SelectSortByEvent("popular", currentCategoryId));
                  },
                ),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );

  Widget _buildSortButton(
    BuildContext context,
    String label,
    String sortByValue,
    bool isSelected,
    VoidCallback onTap,
  ) => Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 12.w),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.primaryColor : AppTheme.white,
            border: Border.all(
              color: isSelected ? AppTheme.primaryColor : AppTheme.colorD3E1F4,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: isSelected ? AppTheme.white : AppTheme.textPrimaryColor,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );

    Widget headerForDeal()=> Container(
          width: double.infinity,
          padding: EdgeInsets.only(
            top: 18.h,
            left: 18.w,
            right: 14.w,
            bottom: 34.h,
          ),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/deal_header.webp'),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(40),
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      context.read<BottomNavCubit>().changePage(0);
                    },
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const Spacer(),
                  Text(
                    "Deals".capitalize(),
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppTheme.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                      onTap: () {
                        context.push(AppRoutes.searchHomePage);
                      },
                      child: Image.asset('assets/images/search.webp', height: 16.h, width: 16.h)),
                  SizedBox(width: 16.w),
                  BlocBuilder<DealBloc, DealState>(

                    builder: (context, state) {
                      final bool hasWishlistItems =
                          state is PromotionsLoadedState &&
                              state.promotionsList.any((e) => e.isFavorite);
                      return InkWell(
                        onTap: () => context.push(AppRoutes.likedDealPage),
                        child: Image.asset(
                          hasWishlistItems
                              ? 'assets/images/like_filled.webp' // filled
                              : 'assets/images/like.webp',  // unfilled
                          height: 16.h,
                          width: 16.w,
                          color: hasWishlistItems
                              ? AppTheme.colorFE8B00
                              : AppTheme.white,
                        ),
                      );
                    },
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              BlocBuilder<DealBloc, DealState>(
              builder: (context, state) => Container(
                    height: 40.h,
                    margin: EdgeInsets.symmetric(horizontal: 66.w),
                    decoration: BoxDecoration(
                      color: AppTheme.lightGrey,
                      borderRadius: BorderRadius.circular(48),
                    ),
                    child: Row(
                      children: [
                        _buildTabButton(context, "Products", 0, !state.isStoreSelected),
                        _buildTabButton(context, "Stores", 1, state.isStoreSelected),
                      ],
                    ),
                  )
              ),
            ],
          ),
        );

}
