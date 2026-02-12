import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../domain/entities/fayda_store_entity.dart';
import '../bloc/fayda_store/fayda_store_bloc.dart';
import '../widgets/store_list_card_shimmer.dart';

class SearchFaydaStoreView extends StatelessWidget {
  const SearchFaydaStoreView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<FaydaStoreBloc>(),
    child: const SearchFaydaStoreScreen(),
  );
}


class SearchFaydaStoreScreen extends StatefulWidget {
  const SearchFaydaStoreScreen({super.key});

  @override
  State<SearchFaydaStoreScreen> createState() =>
      _SearchFaydaStoreScreenState();
}

class _SearchFaydaStoreScreenState extends State<SearchFaydaStoreScreen> {

  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _debounce;
  final String _categoryId = "all_id";
  final int _categoryIdIndex = 0;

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
        context.read<FaydaStoreBloc>().add(FetchFaydaStoreList(
            _categoryId,
            _categoryIdIndex,
            searchValue:_searchController.text.trim()
        ));
      }
    });
  }

  void _onScroll() {
    if (_isBottom) {
      if(_searchController.text.trim().length > 3) {
        context.read<FaydaStoreBloc>().add(FetchMoreFaydaStoreList(
            _categoryId,
            _categoryIdIndex,
            searchValue:_searchController.text.trim()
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
                            Visibility(
                              visible: _searchController.text.trim().isNotEmpty,
                              child: IconButton(
                                icon: Icon(Icons.clear, color: Colors.red,size: 20.r,),
                                onPressed: () {
                                  _searchController.clear();
                                  context.read<FaydaStoreBloc>().add(ClearFaydaSearchStoreEvent());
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
            Expanded(child: _list(context)),
          ],
        ),
      )
  );

}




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
          padding: EdgeInsets.only(left: 16.w, right: 16.w,top: 16.h),
          child: ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: state.faydaStores.length,
            itemBuilder: (context, productIndex) => _storeCard(context,state.faydaStores[productIndex]),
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

Widget _storeCard(BuildContext context,FaydaStoreEntity faydaStoreEntity) {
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
            color: Colors.black.withOpacity(0.1), // 10%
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
                  color: Colors.black.withOpacity(0.1), // 10%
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
                        faydaStoreEntity.storeName,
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
                            faydaStoreEntity.types[index], // Use data from your list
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
                        faydaStoreEntity.location,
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
                        color: AppTheme.textPrimaryColor,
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
