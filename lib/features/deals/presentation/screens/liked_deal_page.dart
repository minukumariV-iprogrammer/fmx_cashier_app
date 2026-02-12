import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../bloc/deal/deals_bloc.dart';
import '../bloc/deal/deals_event.dart';
import '../bloc/deal/deals_state.dart';
import '../cubit/favorite/favorite_cubit.dart';
import '../widgets/product_card_shimmer.dart';
import '../widgets/product_card_widget.dart';


class LikedDealView extends StatelessWidget {
  const LikedDealView({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
      providers: [
        BlocProvider<DealBloc>(create: (_) => sl<DealBloc>(),),
        BlocProvider(create: (context) => sl<FavoriteCubit>(),),
      ],
      child: const LikedDealPage(),
    );
}

class LikedDealPage extends StatefulWidget {
  const LikedDealPage({super.key});

  @override
  State<LikedDealPage> createState() => _LikedDealPageState();
}

class _LikedDealPageState extends State<LikedDealPage> {
  final _scrollController = ScrollController();
  final String _categoryId = "all_id";
  final int _categoryIdIndex = 0;
  
  @override
  void initState() {
    _scrollController.addListener(_onScroll);
    context.read<DealBloc>().add(FetchPromotionsList(
        Constant.products,
        Constant.hotDeals,_categoryId,
        _categoryIdIndex,
        isFavorite: true
    ));
    super.initState();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<DealBloc>().add(FetchMorePromotionsList(
          Constant.products,
          Constant.hotDeals,_categoryId,
          _categoryIdIndex,
          isFavorite: true
      ));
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
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
                top: 10.h, left: 16.w, right: 16.w, bottom: 10.h),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.arrow_back),
                ),
                Text('My Favourite',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.textBlack,
                      fontWeight: FontWeight.w500,
                      fontSize: 13.sp
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              controller: _scrollController,
              child: _listProducts(context),
            ),
          ),
        ],
      ),
    );
}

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
                // Text('No Products Exist',
                Text('No item exists',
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
        return const SizedBox.shrink();
      }
    },
  );