import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/cubit/tab_cubit.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../bloc/deal/deals_bloc.dart';
import '../bloc/deal/deals_event.dart';
import '../bloc/deal/deals_state.dart';
import '../bloc/fayda_store/fayda_store_bloc.dart';
import '../cubit/favorite/favorite_cubit.dart';
import '../widgets/fayda_store_widget.dart';
import '../widgets/product_card_shimmer.dart';
import '../widgets/product_card_widget.dart';
import '../widgets/store_card_widget.dart';
import '../widgets/store_list_card_shimmer.dart';

class SearchHomeView extends StatelessWidget {
  const SearchHomeView({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => sl<FaydaStoreBloc>()),
      BlocProvider(create: (_) => sl<DealBloc>()),
      BlocProvider(create: (_) => sl<TabCubit>()),
      BlocProvider(create: (_) => sl<FavoriteCubit>()),
    ],
    child: const SearchHomeScreen(),
  );
}


class SearchHomeScreen extends StatefulWidget {
  const SearchHomeScreen({super.key});

  @override
  State<SearchHomeScreen> createState() =>
      _SearchHomeScreenState();
}

class _SearchHomeScreenState extends State<SearchHomeScreen> {

  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _debounce;
  final String _categoryId = "all_id";
  final int _categoryIdIndex = 0;
  final ValueNotifier<bool> _showClearButton = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _searchController.addListener(_onSearchChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(_focusNode);
      final tabState = context.read<TabCubit>().state;
      if (tabState is TabInitial) {
        _fetchInitialData(tabState.tabIndex);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _focusNode.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  void _onSearchChanged() {
    final text = _searchController.text;
    _showClearButton.value = text.trim().isNotEmpty;
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      final tabState = context.read<TabCubit>().state;
      if (tabState is! TabInitial) return;
      if (_searchController.text.trim().length > 3) {
        final state = context.read<TabCubit>().state;
        if (state is TabInitial) {
          switch (state.tabIndex) {
            case 0:
              context.read<FaydaStoreBloc>().add(FetchFaydaStoreList(
                  _categoryId,
                  _categoryIdIndex,
                  searchValue: _searchController.text.trim()
              ));
              break;
            case 1:
              context.read<DealBloc>().add(FetchPromotionsList(
                  Constant.products,
                  Constant.hotDeals,_categoryId,
                  _categoryIdIndex,
                  searchValue: _searchController.text.trim()
              ));
              break;
            case 2:
              context.read<DealBloc>().add(FetchStoreWithPromotionsList(
                  Constant.store,
                  _categoryId,
                  _categoryIdIndex,
                  searchValue: _searchController.text.trim()
              ));
              break;
          }
        }
      }else if(_searchController.text.trim().isEmpty){
        _fetchInitialData(tabState.tabIndex);
      }
    });
  }

  void _fetchInitialData(int tabIndex) {
    switch (tabIndex) {
      case 0:
        context.read<FaydaStoreBloc>().add(
          FetchFaydaStoreList(_categoryId, _categoryIdIndex),
        );
        break;

      case 1:
        context.read<DealBloc>().add(
          FetchPromotionsList(
            Constant.products,
            Constant.hotDeals,
            _categoryId,
            _categoryIdIndex,
          ),
        );
        break;
    }
  }


  void _onScroll() {
    if (_isBottom) {
      if (_searchController.text.trim().length > 3) {
        final state = context.read<TabCubit>().state;
        if (state is TabInitial) {
          switch (state.tabIndex) {
            case 0:
              context.read<FaydaStoreBloc>().add(FetchMoreFaydaStoreList(
                  _categoryId,
                  _categoryIdIndex,
                  searchValue: _searchController.text.trim()
              ));
              break;
            case 1:
              context.read<DealBloc>().add(FetchMorePromotionsList(
                  Constant.products,
                  Constant.hotDeals,
                  _categoryId,
                  _categoryIdIndex,
                  searchValue: _searchController.text.trim()
              ));
              break;
            case 2:
              context.read<DealBloc>().add(FetchMoreStoreWithPromotionsList(
                  Constant.store,
                  _categoryId,
                  _categoryIdIndex,
                  searchValue: _searchController.text.trim()
              ));
              break;
          }
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) => ScreenWrapper(
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: [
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
                    child: BlocBuilder<FaydaStoreBloc, FaydaStoreState>(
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
                                  hintText: "Search for stores or products",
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
                            ValueListenableBuilder<bool>(
                              valueListenable: _showClearButton,
                              builder: (context, isVisible, child) => Visibility(
                                  visible: isVisible,
                                  child: IconButton(
                                    icon: Icon(Icons.clear, color: Colors.red, size: 20.r),
                                    onPressed: () {
                                      _searchController.clear();
                                      _showClearButton.value = false;
                                      context.read<FaydaStoreBloc>().add(ClearSearchStoreEvent(0));
                                      context.read<DealBloc>().add(ClearSearchProductEvent());
                                      context.read<DealBloc>().add(ClearSearchDealsEvent());
                                    },
                                  ),
                                ),
                            ),

                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 16.h,bottom: 16.h),
              child: _selectTabWidget(context,_categoryId,_categoryIdIndex,_searchController,_fetchInitialData),
            ),
            Expanded(child: SingleChildScrollView(
                controller: _scrollController,
                physics: const ClampingScrollPhysics(),
                child: _buildTabContent(context))),
          ],
        ),
      )
  );
}

Widget _selectTabWidget(BuildContext context, String categoryId,int categoryIdIndex,TextEditingController searchController,void Function(int) onTabChanged,) {
  final tabTitles = <String>["Stores", "Products",];
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 4.h),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
    ),
    width: double.infinity,
    child: BlocBuilder<TabCubit, TabState>(
      builder: (context, state) {
        final selectedIndex = (state is TabInitial) ? state.tabIndex : 0;
        return Row(
          children: List.generate(tabTitles.length, (index) {
            final isSelected = selectedIndex == index;
            return Expanded(
              child: InkWell(
                onTap: () {
                  context.read<TabCubit>().changeTab(index);

                  if(searchController.text.trim().length > 3) {
                    // Search-based fetch
                    switch (index) {
                      case 0:
                        context.read<FaydaStoreBloc>().add(FetchFaydaStoreList(
                            categoryId,
                            categoryIdIndex,
                            searchValue: searchController.text.trim(),),);
                        break;
                      case 1:
                        context.read<DealBloc>().add(FetchPromotionsList(
                            Constant.products,
                            Constant.hotDeals,
                            categoryId,
                            categoryIdIndex,
                            searchValue: searchController.text.trim(),),);
                        break;
                    }
                  } else {
                    onTabChanged(index);
                  }
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      child: Text(
                        tabTitles[index],
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: isSelected
                              ? AppTheme.primaryColor
                              : AppTheme.textPrimaryColor,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      height: 3.h,
                      margin: EdgeInsets.symmetric(horizontal: 16.w),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppTheme.primaryColor
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    Container(
                      height: 1.h,
                      width: double.infinity,
                      color: AppTheme.greyText,
                    ),
                  ],
                ),
              ),
            );
          }),
        );
      },
    ),
  );
}

Widget _buildTabContent(BuildContext context) => BlocBuilder<TabCubit, TabState>(
  builder: (context, state) {
    if (state is TabInitial) {
      switch (state.tabIndex) {
        case 0:
          return _listStores(context);
        case 1:
          return _listProducts(context);
        // case 2:
        //   return _storeWithPromotionsList(context);
        default:
          return const SizedBox.shrink();
      }
    }
    return const SizedBox.shrink();
  },
);

Widget _listStores(BuildContext context) => BlocBuilder<FaydaStoreBloc, FaydaStoreState>(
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
          padding: EdgeInsets.only(left: 16.w, right: 16.w,),
          child: ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.faydaStores.length,
            itemBuilder: (context, productIndex) => FaydaStoreCardWidget(faydaStoreEntity: state.faydaStores[productIndex]),
            separatorBuilder: (context, index) => SizedBox(height: 10.w),
          ),
        );
      }
    }else if(state is FaydaStoreError){
      return const SizedBox.shrink();
    }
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
  },
);

Widget _listProducts(BuildContext context) => BlocBuilder<DealBloc, DealState>(
  builder: (context, state) {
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
            mainAxisExtent: 346.h,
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
    }
  },
);


