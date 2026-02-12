import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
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
import '../cubit/banner/banner_cubit.dart';

class BannerBottomIndicatorView extends StatelessWidget {
  final String forPage;
  const BannerBottomIndicatorView({required this.forPage, super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<BannerCubit>(
      create: (_) =>
      forPage == Constant.bannerForHomeP1 || forPage == Constant.bannerForHomeP2 || forPage == Constant.bannerForHomeP3
          ? sl<BannerCubit>()
          : sl<BannerCubit>()..getBanner(forPage),
      child: BannerWithBottomIndicator(forPage: forPage),
    );
}

class BannerWithBottomIndicator extends StatelessWidget {
  final String forPage;
  const BannerWithBottomIndicator({required this.forPage, super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
      valueListenable: sl<ValueNotifier<int>>(instanceName: Constant.cityChangeNotifier),
      builder: (context, value, child) {
        forPage == Constant.bannerForHomeP1  || forPage == Constant.bannerForHomeP2 || forPage == Constant.bannerForHomeP3 ? context.read<BannerCubit>().getBanner(forPage) : null;
        return BlocBuilder<BannerCubit, BannerState>(
          builder: (context, state) {
            if (state is BannerLoadingState) {
              return _buildBannerShimmer();
            } else if (state is BannerSuccessState) {
              if (state.bannerList.isEmpty) {
                return const SizedBox.shrink();
              }
              final banners = state.bannerList;
              final isSingleBanner = banners.length <= 1;

              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 16.h),
                  CarouselSlider.builder(
                    itemCount: banners.length,
                    itemBuilder: (context, index, realIndex) {
                      final banner = banners[index];
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: isSingleBanner ? 16.w : 8.w),
                        width: double.infinity,
                        child: GestureDetector(
                          onTap: (){
                            context.push(AppRoutes.upcomingEvents);
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12.r),
                            child: CachedNetworkImage(
                              imageUrl: ApiConstants.s3BucketPathWithoutSlash + banner.bannerImageUrl,
                              fit: BoxFit.cover,
                              placeholder: (context, url) =>
                              const Center(child: CircularProgressIndicator()),
                              errorWidget: (context, url, error) => Image.asset(
                                'assets/images/no_image.webp',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    options: CarouselOptions(
                      height: 160.h,
                      viewportFraction: isSingleBanner ? 1.0 : 0.9,
                      autoPlay: !isSingleBanner,
                      enableInfiniteScroll: !isSingleBanner,
                      onPageChanged: (index, reason) {
                        context.read<BannerCubit>().onPageChanged(index);
                      },
                    ),
                  ),
                  if (!isSingleBanner)
                    Padding(
                      padding: EdgeInsets.only(top: 12.h),
                      child: _buildBottomIndicator(
                        context,
                        banners.length,
                        state.currentIndex,
                      ),
                    ),
                ],
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        );
      },
    );

  // Widget _buildBottomIndicator(BuildContext context, int total, int currentIndex) => Row(
  //     mainAxisAlignment: MainAxisAlignment.center,
  //     children: List.generate(total, (index) {
  //       final isSelected = index == currentIndex;
  //       return AnimatedContainer(
  //         duration: const Duration(milliseconds: 300),
  //         margin: EdgeInsets.symmetric(horizontal: 3.w),
  //         width: isSelected ? 12.w : 6.w,
  //         height: 6.h,
  //         decoration: BoxDecoration(
  //           color: isSelected ? Theme.of(context).primaryColor : AppTheme.grey,
  //           borderRadius: BorderRadius.circular(4.r),
  //         ),
  //       );
  //     }),
  //   );
  Widget _buildBottomIndicator(BuildContext context, int total, int currentIndex) => SizedBox(

      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(total, (index) => index == currentIndex?
              Container(
                  padding: EdgeInsets.only(left: 5.w,right: 5.w,top: 2.h,bottom: 2.h),
                  decoration: BoxDecoration(
                    color: AppTheme.white,
                    borderRadius: BorderRadius.circular(100),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.textBlack.withValues(alpha: 0.2),
                        blurRadius: 4,          // Small blur for subtle effect
                        offset: const Offset(0, 2),   // Shadow only downward (Y-axis)        // position of the shadow (X, Y)
                      ),
                    ],
                    // color: AppTheme.white,
                  ),
                  child: Text("${index+1}/$total",
                    style: TextStyle(
                        color: AppTheme.textBlack,
                        fontSize:9.sp,
                        fontWeight: FontWeight.w600
                    ),)):
              Container(
                width: 5.w,
                height: 5.h,
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color:AppTheme.grey,
                ),
              )),
          ),
        ],
      ),
    );

  Widget _buildBannerShimmer() => Container(
      height: 150.h,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      child: AppShimmerView(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      ),
    );
}