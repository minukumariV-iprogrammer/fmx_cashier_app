import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/di/service_locator.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../core/constants/constant.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../../domain/entities/market_place_entity.dart';
import '../cubit/market_place/market_place_cubit.dart';

class MarketPlaceView extends StatelessWidget {
  const MarketPlaceView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<MarketPlaceCubit>(
      create: (_) => sl<MarketPlaceCubit>(),
      child: const MarketPlaceWidget(),
    );
}

class MarketPlaceWidget extends StatelessWidget {
  const MarketPlaceWidget({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
      valueListenable: sl<ValueNotifier<int>>(instanceName: Constant.cityChangeNotifier),
      builder: (context, value, child) {
        context.read<MarketPlaceCubit>().getMarketPlaceList();
        return BlocBuilder<MarketPlaceCubit, MarketPlaceState>(
          builder: (context, state) {
            if (state is MarketPlaceLoadingState) {
              return Center(child: _marketPlaceShimmer());
            } else if (state is MarketPlaceSuccessState) {
              if(state.upComingMarketPlace.isEmpty) {
                return const SizedBox.shrink();
              }else{
                return Container(
                  height: 213.h,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/images/market_place_bg.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.all(16),
                    children: [
                      Container(
                        width: 220,
                        padding: EdgeInsets.only(right: 16.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 10.h),
                            Text(
                              "MARKETPLACE",
                              // 'MARKETPLACE',
                              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                color: AppTheme.white,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 18.h),
                            Text(
                              "Got Something to Sell? Looking to Buy?",
                              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: AppTheme.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,

                              ),
                            ),
                            SizedBox(height: 14.h),
                            Text('Buy Smart. Sell Fast.\nStay Local.',
                              style: Theme.of(
                                context,
                              ).textTheme.labelMedium?.copyWith(
                                color: AppTheme.white,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,

                              ),
                            ),
                            SizedBox(height: 14.h),
                            InkWell(
                              onTap: () {
                                context.push( AppRoutes.marketPlaceAds);
                              },
                              child: Row(
                                children: [
                                  Text(
                                    'Explore',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelLarge?.copyWith(
                                      color: AppTheme.primaryColor,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w600,

                                    ),
                                  ),
                                  Image.asset(
                                    'assets/images/chevron-right.png',
                                    height: 14.h,
                                    width: 14.w,
                                    color: AppTheme.primaryColor,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      ...state.upComingMarketPlace.map((item) => InkWell(onTap:(){
                        context.push( AppRoutes.marketPlaceAds);
                      },child: _marketPlaceCard(context: context, item: item))),
                    ],
                  ),
                );
              }
            } else {
              return const SizedBox.shrink();
            }
          },
        );
      }
    );

  Widget _marketPlaceCard({
    required BuildContext context,
    required MarketplaceItemEntity item,
  }) => Container(
      margin: const EdgeInsets.only(right: 12),
      width: 119.w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: CustomNetworkImage(
              height: 83.h,
              width: 106.w,
              imageUrl: ApiConstants.s3BucketPathWithoutSlash + (item.imageUrl ?? ""),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Text(item.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
               SizedBox(height: 2.h),
              Text(
                "${item.price}",
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 2.h),
               Text(
                item.shareInfo ?? "",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(fontSize: 10.sp),
              ),

              Text(
                item.additionalInfo ?? "",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.textColor,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,

                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _marketPlaceShimmer() => Container(
      // padding: EdgeInsets.only(left: 16.w, top: 18.h),
      // height: 313.h,
      margin: EdgeInsets.only(left: 16.w,right: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(5, (_) => _marketPlaceWidget()),
            ),
          ),
          SizedBox(height: 16.h),

        ],
      ),
    );

  Widget _marketPlaceWidget() => Container(
      height: 173.h,
      width: 119.w,
      margin: EdgeInsets.only(right: 16.w),
      // padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: AppShimmerView(child: Container()),
    );
}
