import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../domain/entities/coupon_history_summary_entity.dart';
import '../anousment_cubit/anousment_cubit.dart';
import '../bloc/coupons_bloc.dart';


class CouponHistorySection extends StatelessWidget {
  const      CouponHistorySection({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<CouponsBloc, CouponsState>(
      builder: (context, state) => Stack(
          children: [
            Container(height: 265.h, color : Colors.transparent,width: double.infinity),
            Positioned(
              top: 170.h,
              left: 0,
              right: 0,
              child: _buildDrawInfoBanner(context),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Stack(
                children: [
                  ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                      child: Image.asset('assets/images/deal_header.webp', height: 210.h, width: double.infinity, fit: BoxFit.cover)),
                  Positioned(
                    top: 19.h,
                    left: 16.w,
                    right: 16.w,
                    bottom: 16.h,
                    child: Column(
                      children: [
                        _buildHeader(context),
                        SizedBox(height: 14.h),
                        _buildBannerCard(context, state),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
    );

  Widget _buildHeader(BuildContext context) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
            onTap: () => context.pop(),
            child: const Icon(Icons.arrow_back, color: Colors.white)),
        Text(
          'My Coupons',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: 12.sp,
            color: Colors.white,
          ),
        ),
        const Opacity(
          opacity: 0,
          child: Icon(Icons.arrow_back, color: Colors.white),
        ),
      ],
    );

  Widget _buildDrawInfoBanner(BuildContext context) => BlocBuilder<AnousmentCubit, AnousmentState>(
      builder: (context, state) {
        if (state is AnnouncementLoadedState) {
          return Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                'assets/images/top_banner_bg1.webp',
                fit: BoxFit.cover,
                width: double.infinity,
              ),
              Container(
                margin: EdgeInsets.only(top: 39.h),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.info_outline_rounded, size: 14.r),
                      SizedBox(width: 5.w),
                      Flexible(
                        child: Text(
                          state.announcement,
                          style: Theme
                              .of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                            fontSize: 11.sp,
                            color: AppTheme.color233038,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );

  Widget _buildBannerCard(BuildContext context, CouponsState state) => Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        image: const DecorationImage(
          image: AssetImage('assets/images/top_banner_container.webp'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        height: 123.h,
        padding: EdgeInsets.symmetric(vertical: 19.h, horizontal: 15.w),
        child: Center(
          child: _buildCardContent(context, state),
        ),
      ),
    );

  Widget _buildCardContent(BuildContext context, CouponsState state) {
    if (state is CouponsLoadedState) {
      return Center(child: _buildLoadedStateWidget(context, state.summary));
    } else if (state is CouponsError) {
      return const SizedBox.shrink();
    } else {
      return _buildLoadingStateWidget(context);
    }
  }

  Widget _buildLoadedStateWidget(BuildContext context, CouponHistorySummaryEntity summary) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: _buildStatTile(
            context: context,
            imagePath: AppAssets.faydaCoupons,
            title: 'Total Coupons',
            value: summary.totalCoupons.toString(), // Data from entity
          ),
        ),
        SizedBox(width: 7.5.w),
        _verticalDivider(),
        SizedBox(width: 7.5.w),
        Expanded(
          child: _buildStatTile(
            context: context,
            imagePath: AppIcons.won,
            title: 'Won',
            value: summary.wonCoupons.toString(), // Data from entity
          ),
        ),
        SizedBox(width: 7.5.w),
        _verticalDivider(),
        SizedBox(width: 7.5.w),
        Expanded(
          child: _buildStatTile(
            context: context,
            imagePath: AppIcons.unclaimed,
            title: 'Unclaimed',
            value: summary.unclaimedCoupons.toString(), // Data from entity
          ),
        ),
      ],
    );

  Widget _buildLoadingStateWidget(BuildContext context) => const Center(
      child: SizedBox(
        width: 30,
        height: 30,
        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
      ),
    );

  Widget _buildStatTile({
    required BuildContext context,
    required String imagePath,
    required String title,
    required String value,
  }) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(imagePath, height: 31.5.w, width: 33.h),
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            value,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            title,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: AppTheme.white,
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );

  Widget _verticalDivider() => Container(
      width: 1.w,
      height: double.infinity,
      color: AppTheme.greyText.withValues(alpha:0.6),
    );
}
