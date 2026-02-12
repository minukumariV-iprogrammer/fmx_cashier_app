import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/di/service_locator.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../core/constants/constant.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../../../dashboard/cubit/bottom_nav_cubit.dart';
import '../../../deals/domain/entities/fayda_store_entity.dart';
import '../cubit/stores/stores_cubit.dart';
import 'category_more_item.dart';

class FaydaStoreView extends StatelessWidget {
  const FaydaStoreView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<StoresCubit>(
      create: (_) => sl<StoresCubit>(),
      child: const FaydaStoreWidget(),
    );
}

class FaydaStoreWidget extends StatefulWidget {
  const FaydaStoreWidget({super.key});

  @override
  State<FaydaStoreWidget> createState() => _FaydaStoreWidgetState();
}

class _FaydaStoreWidgetState extends State<FaydaStoreWidget> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    _scrollController.addListener(_onScroll);
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<StoresCubit>().getMoreStores();
    }
  }


  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
        valueListenable: sl<ValueNotifier<int>>(instanceName: Constant.cityChangeNotifier),
        builder: (context, value, child) {
          context.read<StoresCubit>().getStores();
          return BlocBuilder<StoresCubit, StoresState>(
            builder: (context, state) {
              if (state is StoresLoadingState) {
                return _faydaStoreShimmer();
              } else if (state is StoresSuccessState) {
                if(state.faydaStores.isEmpty){
                  return const SizedBox.shrink();
                } else {
                  return _faydaStoresGridView(context,state);
                }
              } else if (state is StoresErrorState) {
                return const SizedBox.shrink();
              }
              return const SizedBox.shrink();
            },
          );
        }
    );

  Widget _buildStoreItem(BuildContext context, FaydaStoreEntity item) => InkWell(
      onTap: () {
        context.pushNamed(
          AppRoutes.storeDetails,
          pathParameters: {'storeId': item.faydaStoreId},
        );
      },
      child: SizedBox(
        height: 110.w,
        width: 80.w,
        child: Column(
          children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child : CustomNetworkImage(
                  height: 70.h,
                  width: 70.w,
                  imageUrl: item.storeImage,
                )
            ),
            SizedBox(height: 6.h),
            Text(
              item.storeName,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppTheme.black,
                fontSize: 10.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );

  Widget _faydaStoreShimmer() => Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Shimmer for the title
          AppShimmerView(
            child: Container(
              height: 14.h,
              width: 200.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          // Shimmer for the store items, using a Wrap to match the final layout
          Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            children: List.generate(8, (_) => _shimmerFaydaStoreWidget()),
          ),
        ],
      ),
    );

  Widget _shimmerFaydaStoreWidget() => AppShimmerView(
      child: SizedBox(
        width: 70.w,
        child: Column(
          children: [
            Container(
              height: 70.h,
              width: 70.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            SizedBox(height: 6.h),
            Container(
              height: 8.h,
              width: 50.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SizedBox(height: 4.h),
            Container(
              height: 8.h,
              width: 35.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        ),
      ),
    );

  Widget _faydaStoresGridView(BuildContext context, StoresSuccessState state) {
    final stores = state.faydaStores;
    const maxItems = 8;
    final showMore = stores.length >= maxItems;
    final displayCount = showMore ? maxItems : stores.length;

    final itemWidth = (MediaQuery.of(context).size.width - (17.w * 2) - (20.r * 3)) / 4;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (stores.isNotEmpty)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "FaydaMX PARTNERED STORES (${state.totalRecord})",
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.textPrimaryColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                InkWell(
                  onTap: () => context.read<BottomNavCubit>().changePage(2),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Image.asset('assets/images/right_arrow.webp', height: 18.h),
                  ),
                ),
              ],
            ),
          ),
        SizedBox(height: stores.isNotEmpty ? 10.h : 0),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 17.w),
          child: Wrap(
            spacing: 20.r,
            runSpacing: 20.r,
            children: List.generate(displayCount, (index) {
              final store = stores[index];

              if (showMore && index == displayCount - 1) {
                return SizedBox(
                  width: itemWidth,
                  child: InkWell(
                    onTap: () {
                      context.read<BottomNavCubit>().changePage(2);
                    },
                    child: const MorecategoryItem(),
                  ),
                );
              }

              return SizedBox(
                width: itemWidth,
                child: InkWell(
                  onTap: () {
                    context.pushNamed(
                      AppRoutes.storeDetails,
                      pathParameters: {'storeId': store.faydaStoreId}, // ✅ fixed
                    );
                  },
                  child: _buildStoreItem(context, store),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }


}