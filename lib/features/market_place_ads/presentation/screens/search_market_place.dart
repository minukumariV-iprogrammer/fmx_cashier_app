import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../market_place_ads/presentation/widgets/simmer_market_place_list_item.dart';
import '../bloc/view_ad/market_place_ads_bloc.dart';
import '../widgets/market_place_job_list_item.dart';

class SearchMarketPlaceView extends StatelessWidget {
  const SearchMarketPlaceView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<MarketPlaceAdsBloc>(),
    child: const SearchMarketPlaceScreen(),
  );
}


class SearchMarketPlaceScreen extends StatefulWidget {
  const SearchMarketPlaceScreen({super.key});

  @override
  State<SearchMarketPlaceScreen> createState() =>
      _SearchMarketPlaceScreenState();
}

class _SearchMarketPlaceScreenState extends State<SearchMarketPlaceScreen> {

  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _searchController.addListener(_onSearchChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(_focusNode);
    });
  }

  @override
  void dispose() {
    // Always dispose your controllers and cancel timers!
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _focusNode.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if(_searchController.text.trim().length > 3){
        context.read<MarketPlaceAdsBloc>().add(FetchMarketPlaceAds(
            Constant.getAllAds, "",
            searchValue: _searchController.text.trim()
        ));
      }
    });
  }

  void _onScroll() {
    if (_isBottom) {
      if(_searchController.text.trim().length > 3) {
        context.read<MarketPlaceAdsBloc>().add(FetchMoreMarketPlaceAds(
            Constant.getAllAds, "",
            searchValue: _searchController.text.trim()
        ));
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
  Widget build(BuildContext context) => ScreenWrapper(
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: [
            // Custom Search AppBar
            Padding(
              padding: EdgeInsets.only(left: 16.w,right: 16.w,top: 16.h),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      context.pop();
                    },
                    child: const Icon(Icons.arrow_back, color: Colors.black),
                  ),
                  SizedBox(width: 6.w),
                  Expanded(
                    child: BlocBuilder<MarketPlaceAdsBloc, MarketPlaceAdsState>(
                      builder: (context, state) => Container(
                        height: 40.h,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppTheme.white,
                          border: Border.all(color: Colors.black.withOpacity(0.5)),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.only(left: 16.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _searchController,
                                focusNode: _focusNode,
                                decoration: InputDecoration(
                                  fillColor: Colors.transparent,
                                  hintText: "Search for anything..",
                                  hintStyle: const TextStyle(color: Colors.grey),
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  disabledBorder: InputBorder.none,
                                  isCollapsed: true,
                                  contentPadding: EdgeInsets.symmetric(vertical: 5.h),
                                ),
                                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: AppTheme.black,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            Visibility(
                              visible: _searchController.text.trim().isNotEmpty,
                              child: IconButton(
                                icon: Icon(Icons.clear, color: Colors.red,size: 20.r,),
                                onPressed: () {
                                  _searchController.clear();
                                },
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Content Body
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: BlocBuilder<MarketPlaceAdsBloc, MarketPlaceAdsState>(
                  builder: (context, state) {
                    if (state is MarketPlaceAdsLoading) {
                      return _buildShimmerList();
                    } else if (state is MarketPlaceAdsLoaded) {
                      if(state.ads.isEmpty){
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: 100.h),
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
              ),
            ),
          ],
        ),
      )
  );

}


Widget _buildShimmerList() => ListView.builder(
  physics: const NeverScrollableScrollPhysics(),
  itemCount: 8,
  shrinkWrap: true,
  padding: EdgeInsets.zero,
  itemBuilder: (context, index) => const SimmerJobListItem(),
);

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
