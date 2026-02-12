import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../classified_ads/presentation/widgets/simmer_my_request_job_list_item.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../bloc/view_ad/market_place_ads_bloc.dart';
import '../widgets/my_request_job_list_item.dart';

class MarkerPlaceByCategoryList extends StatefulWidget {
  const MarkerPlaceByCategoryList({super.key});

  @override
  State<MarkerPlaceByCategoryList> createState() => _MarkerPlaceByCategoryListState();
}

class _MarkerPlaceByCategoryListState extends State<MarkerPlaceByCategoryList> {
  String? title;
  String? categoryId;
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void didChangeDependencies() {
    final state = GoRouterState.of(context);
    final data = state.extra as Map<String, dynamic>;
    title = data['name'];
    categoryId = data['categoryId'];
    context.read<MarketPlaceAdsBloc>().add(FetchMarketPlaceAds(Constant.getAllAds,categoryId ?? "") );
    super.didChangeDependencies();
  }


  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<MarketPlaceAdsBloc>().add(FetchMoreMarketPlaceAds(Constant.mySelfAds,categoryId ?? ""));
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) => ScreenWrapper(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push(AppRoutes.createClassifiedAdScreen);
        },
        label: Text(
          'Sell Anything',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: Colors.white,
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        icon: const Icon(Icons.add, color: Colors.white),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 10.h, left: 16.w, right: 16.w, bottom: 10.h),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.arrow_back),
                ),
                Text('My Products',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.textBlack,
                      fontWeight: FontWeight.w500,
                      fontSize: 13.sp
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              controller: _scrollController,
              child: Column(
                children: [
                  BlocBuilder<MarketPlaceAdsBloc, MarketPlaceAdsState>(
                    builder: (context, state) {
                      if (state is MarketPlaceAdsLoading) {
                        return _buildShimmerList();
                      } else if (state is MarketPlaceAdsLoaded) {
                        if (state.ads.isEmpty ?? true) {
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
                                Text('No Product Exist',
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
                          return _buildListView(state);
                        }
                      } else if (state is MarketPlaceAdsError) {
                        return Center(child: Text(state.message));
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
        ],
      ),
    );

  Widget _buildShimmerList() => ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 8,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) => const SimmerMyRequestJobListItem(),
    );

  Widget _buildListView(MarketPlaceAdsLoaded state) => Column(
      children: [
        ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          itemCount: state.ads.length,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) => MyRequestJobListItem(productAd: state.ads[index]),
        ),
        if (state.isLoadingMore)
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Center(child: CircularProgressIndicator()),
          ),
      ],
    );
}




