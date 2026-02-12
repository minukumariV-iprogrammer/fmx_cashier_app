import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/domain/entities/service_category.dart';
import '../../../home/presentation/cubit/categories/product_categories_cubit.dart';
import '../../../home/presentation/widgets/banner_bottom_indicator_view.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../../../service_provider/widgets/cateory_bottom_sheet.dart';
import '../../../service_provider/widgets/service_provider_categories.dart';
import '../../../service_provider/widgets/service_provider_category_shimmer.dart';
import '../bloc/view_ad/market_place_ads_bloc.dart';
import '../widgets/market_place_ads_app_bar.dart';
import '../widgets/market_place_job_list_item.dart';
import '../widgets/simmer_market_place_list_item.dart';

class MarketPlaceAdsScreen extends StatefulWidget {
  const MarketPlaceAdsScreen({super.key});

  @override
  State<MarketPlaceAdsScreen> createState() => _ClassifiedAdsScreenState();
}

class _ClassifiedAdsScreenState extends State<MarketPlaceAdsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<MarketPlaceAdsBloc>().add(const FetchMarketPlaceAds(Constant.getAllAds,""));
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<MarketPlaceAdsBloc>().add(const FetchMoreMarketPlaceAds(Constant.getAllAds,""));
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<ProductCategoriesCubit, ProductCategoriesState>(
    builder: (context, state) => ScreenWrapper(
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => context.push(
              AppRoutes.marketPlaceAdsCreate,
              extra: {
                'productCategoryList': (state is ProductCategoriesLoaded) ? state.productCategories : [],
              }),
          label: Text(
            'Sell Anything',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: Colors.white,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          icon: const Icon(Icons.add, color: Colors.white),
          backgroundColor: Theme.of(context).colorScheme.primary,
        ),
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          controller: _scrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MarketPlaceAppBar(),
              const BannerBottomIndicatorView(forPage: Constant.bannerMarketplaceP1),

              BlocBuilder<ProductCategoriesCubit, ProductCategoriesState>(
                  builder: (context, state) {
                    if(state is ProductCategoriesLoading){
                      return const ServiceProviderCategoryShimmer();
                    }else if(state is ProductCategoriesLoaded){
                      return _categoryGridView(state);
                    }
                    return const SizedBox.shrink();
                  }
              ),


              BlocBuilder<MarketPlaceAdsBloc, MarketPlaceAdsState>(
                builder: (context, state) {
                  if (state is MarketPlaceAdsLoading) {
                    return _buildShimmerList();
                  } else if (state is MarketPlaceAdsLoaded) {
                    if(state.ads.isEmpty){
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
                            Text('No Sell Item Exist',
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
                    }
                    return Column(
                      children: [
                        SizedBox(height: 10.h,),
                        _buildListView(state),
                      ],
                    );
                  } else if (state is MarketPlaceAdsError) {
                    return const SizedBox.shrink();
                  }
                  return const SizedBox.shrink();
                },
              ),
              const NeedHelpCard(),
              SizedBox(height: 10.h),
              const AppFooter(),
            ],
          ),
        ),
      ),
);

  Widget _buildShimmerList() => ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 8,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) => const SimmerJobListItem(),
    );

  Widget _categoryGridView(ProductCategoriesLoaded state) {
    final categories = state.productCategories ?? [];
    final showCount = categories.length >= 8 ? 8 : categories.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Categories'.toUpperCase(),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.textPrimaryColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              InkWell(
                onTap: () {
                  showCategoryBottomSheet(
                    context,
                    categories,
                    "market",
                  );
                },
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Image.asset(
                    'assets/images/right_arrow.webp',
                    height: 18.h,
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 17.w),
          child: Wrap(
            spacing: 20.r,
            runSpacing: 20.r,
            children: List.generate(showCount, (index) {
              final itemWidth = (MediaQuery.of(context).size.width - (17.w * 2) - (20.r * 3)) / 4;
              if (index == 7 && categories.length >= 8) {
                final spModel = ServiceCategory(
                  id: "100",
                  name: 'More',
                  logo: AppAssets.more,
                );
                return GestureDetector(
                  onTap: () {
                    showCategoryBottomSheet(context, categories,"market");
                  },
                  child: SizedBox(
                    width: itemWidth,
                    child: ServiceProviderCategories(
                      model: spModel,
                      isLocalAsset: true,
                    ),
                  ),
                );
              }

              return GestureDetector(
                onTap: () => context.push(AppRoutes.marketPlaceCategoryList, extra: {
                  'name': categories[index].name,
                  'categoryId': categories[index].id,
                }),
                child: SizedBox(
                  width: itemWidth,
                  child: ServiceProviderCategories(model: categories[index]),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildListView(MarketPlaceAdsLoaded state) => Column(
      children: [
        ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          itemCount: state.ads.length,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) => MarketplaceJobListItem(productAd: state.ads[index]),
        ),
        if (state.isLoadingMore)
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Center(child: CircularProgressIndicator()),
          ),
      ],
    );
}