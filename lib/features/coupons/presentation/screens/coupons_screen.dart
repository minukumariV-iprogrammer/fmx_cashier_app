import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/how_it_work_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../anousment_cubit/anousment_cubit.dart';
import '../bloc/coupons_bloc.dart';
import '../cubit/tab_coupons_cubit.dart';
import '../widgets/coupon_history_top_banner.dart';
import '../widgets/coupons_item.dart';

class CouponConst {
  static const String fromShopping = "From Shopping";
  static const String wonPrice = "Won Prize";
  static const String eligibleForNextDraw = "Eligible for Next Draw";
}

class CouponsScreenView extends StatelessWidget {
  final bool fromClaim ;
  const CouponsScreenView({super.key, this.fromClaim = false});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => sl<CouponsBloc>()),
      BlocProvider(create: (_) => sl<TabCouponsCubit>()),
      BlocProvider(create: (_) => sl<AnousmentCubit>()),
    ],
    child:  CouponsScreen(fromClaim:fromClaim),
  );
}

class CouponsScreen extends StatefulWidget {
  final bool fromClaim ;
   CouponsScreen({super.key, this.fromClaim = false});

  @override
  State<CouponsScreen> createState() => _CouponsScreenState();
}

class _CouponsScreenState extends State<CouponsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    final int initialTabIndex = widget.fromClaim ? 1 : 0;
    context.read<TabCouponsCubit>().changeTab(initialTabIndex);
    context.read<CouponsBloc>().add(FetchCouponsItemList(widget.fromClaim? CouponConst.wonPrice:CouponConst.fromShopping));
    context.read<AnousmentCubit>().fetchAnnouncement();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onTabSelected(int index) {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }

    context.read<TabCouponsCubit>().changeTab(index);
    final category = _getCategoryForIndex(index);
    context.read<CouponsBloc>().add(FetchCouponsItemList(category));
  }

  String _getCategoryForIndex(int index) {
    switch (index) {
      case 1:
        return CouponConst.wonPrice;
      case 2:
        return CouponConst.eligibleForNextDraw;
      case 0:
      default:
        return CouponConst.fromShopping;
    }
  }


  @override
  Widget build(BuildContext context) => ScreenWrapper(
    child: Column(
      children: [
        const CouponHistorySection(),
        Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: _selectTabWidget(context, _onTabSelected),
        ),
        Expanded(
          child: SingleChildScrollView(
            controller: _scrollController,
            physics: const ClampingScrollPhysics(),
            child: _buildTabContent(context),
          ),
        ),
      ],
    ),
  );
}

Widget _selectTabWidget(BuildContext context, ValueChanged<int> onTabSelected) {
  final tabTitles = <String>[CouponConst.fromShopping, CouponConst.wonPrice, CouponConst.eligibleForNextDraw];
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
    ),
    width: double.infinity,
    child: BlocBuilder<TabCouponsCubit, TabCouponsState>(
      builder: (context, state) {
        final selectedIndex = (state is TabCouponsInitial) ? state.tabIndex : 0;
        return Row(
          children: List.generate(tabTitles.length, (index) {
            final isSelected = selectedIndex == index;
            return Expanded(
              child: InkWell(
                onTap: () => onTabSelected(index), // Use the passed callback
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      child: Text(
                        tabTitles[index],
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: isSelected ? AppTheme.primaryColor : AppTheme.textPrimaryColor,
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
                        color: isSelected ? AppTheme.primaryColor : Colors.transparent,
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

Widget _buildTabContent(BuildContext context) => BlocBuilder<TabCouponsCubit, TabCouponsState>(
  builder: (context, state) {
    final tabIndex = (state is TabCouponsInitial) ? state.tabIndex : 0;
    return Column(
      children: [
        _listCoupons(context, tabIndex),
        SizedBox(height: 16.h),
        const HowItWorksWidget(
          content: Column(),
        ),
        const NeedHelpCard(),
        SizedBox(height: 16.h),
        const AppFooter(),
      ],
    );
  },
);

Widget _listCoupons(BuildContext context, int index) => BlocBuilder<CouponsBloc, CouponsState>(
  builder: (context, state) {
    if (state is CouponsLoadingState) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: ListView.separated(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 10,
          itemBuilder: (context, productIndex) => const CouponsItemShimmer(),
          separatorBuilder: (context, index) => SizedBox(height: 10.w),
        ),
      );
    } else if (state is CouponsLoadedState) {
      if (state.coupons.isEmpty) {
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
              Text(
                'No Coupons Exist',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.textBlack,
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
        );
      } else {
        return Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: ListView.separated(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: state.coupons.length,
                itemBuilder: (context, productIndex) => CouponsItem(
                  coupon: state.coupons[productIndex],
                  tabIndex: index,
                ),
                separatorBuilder: (context, index) => SizedBox(height: 10.w),
              ),
            ),
            // 5. Conditionally show the "Load More" button
            if (!state.hasReachedMax)
              Center(
                child: TextButton(
                  onPressed: () {
                    final tabState = context.read<TabCouponsCubit>().state;
                    if (tabState is TabCouponsInitial) {
                      switch (tabState.tabIndex) {
                        case 0:
                          context.read<CouponsBloc>().add(FetchMoreCouponsItemList(CouponConst.fromShopping));
                          break;
                        case 1:
                          context.read<CouponsBloc>().add(FetchMoreCouponsItemList(CouponConst.wonPrice));
                          break;
                        case 2:
                          context.read<CouponsBloc>().add(FetchMoreCouponsItemList(CouponConst.eligibleForNextDraw));
                          break;
                      }
                    }
                  },
                  child: const Text("Load More"),
                ),
              ),
          ],
        );
      }
    } else if (state is CouponsError) {
      // You might want to display an error message here
      return const Center(child: Text("Failed to load coupons."));
    }
    return const SizedBox.shrink();
  },
);