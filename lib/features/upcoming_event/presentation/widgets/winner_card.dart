import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../../domain/entities/winner_entity.dart';

class WinnerCard extends StatelessWidget {
  final WinnerEntity winner;
  final int rank;
  const WinnerCard({required this.winner, required this.rank, super.key,});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.labelMedium;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: winner.isMyCoupon == true ?  AppTheme.color79C86 : AppTheme.grey, width: 1.8.w),
        gradient: winner.isMyCoupon  == true
            ? const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppTheme.colorFFD071, AppTheme.colorFF971A])
            : const LinearGradient(
            colors: [AppTheme.white, AppTheme.white]),

      ),
      child: Padding(
        padding: EdgeInsets.only(left: 12.w,top: 12.h,bottom: 10.h,right: 12.w),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                CustomNetworkImage(
                  height: 40.h,
                  width: 40.w,
                  isCircular: true,
                  imageUrl: winner.avatarUrl,
                ),
                if (winner.isMyCoupon == true)
                  Positioned(
                    top: -12.h,
                    left: 0.w,
                    child: Image.asset(AppIcons.crown, width: 20.w, height: 20.h),
                  ),
              ],
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(winner.name.capitalize(), maxLines: 1,style: textTheme?.copyWith(fontWeight: FontWeight.w600, fontSize: 15.sp, color: AppTheme.color323232, overflow: TextOverflow.ellipsis,)),
                  SizedBox(height: 3.h),
                  Visibility(
                      visible: winner.isMyCoupon ?? false,
                      child: Text(winner.shopName.capitalize(), maxLines: 1,style: textTheme?.copyWith(fontWeight: FontWeight.w500, fontSize: 11.sp))),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(children: [
                  Image.asset(AppIcons.giftIcon, height: 14.h, width: 14.w),
                  SizedBox(width: 6.w),
                  Text(winner.prize, style: textTheme?.copyWith(fontSize: 11.sp, fontWeight: FontWeight.w500))
                ]),
                SizedBox(height: 6.h),
                if (winner.isMyCoupon == true)
                  Row(
                    children: [
                      Visibility(
                        visible: winner.isClaimed == true,
                        child: Image.asset(
                            AppIcons.verifiedCheck, color: AppTheme.color407435,
                            height: 10.h,
                            width: 10.w),
                      ),
                      SizedBox(width: 6.w),
                      InkWell(
                        onTap: () {
                          if(winner.isClaimed == true){
                            null;
                          }else{
                            context.pushNamed(
                              AppRoutes.storeDetails,
                              pathParameters: {'storeId': winner.shopId},
                            );
                          }
                        },
                        child: Text(winner.isClaimed == true ? 'Claimed' : 'Visit Store To Claim', style: textTheme?.copyWith(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w500,
                            color: winner.isClaimed == true ? AppTheme.color407435 : AppTheme.primaryColor)),
                      )
                    ],
                  ),
              ],
            ),
            SizedBox(width: 6.w),
          ],
        ),
      ),
    );
  }
}


class WinnerCardShimmer extends StatelessWidget {
  final int rank;

  const WinnerCardShimmer({required this.rank, super.key,});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.labelMedium;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppTheme.grey, width: 1.8.w),
      ),
      child: Padding(
        padding: EdgeInsets.only(left: 12.w,top: 12.h,bottom: 10.h,right: 12.w),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                AppShimmerView(
                  child: CustomNetworkImage(
                    height: 40.h,
                    width: 40.w,
                    isCircular: true,
                    imageUrl: "",
                  ),
                ),
                  Positioned(
                    top: -12.h,
                    left: 0.w,
                    child: AppShimmerView(child: Image.asset(AppIcons.crown, width: 20.w, height: 20.h)),
                  ),
              ],
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppShimmerView(child: Text("Dianne Dianne ", maxLines: 1,style: textTheme?.copyWith(fontWeight: FontWeight.w600, fontSize: 15.sp, color: AppTheme.color323232))),
                  SizedBox(height: 3.h),
                  AppShimmerView(child: Text("   Dianne Dianne         ", maxLines: 1,style: textTheme?.copyWith(fontWeight: FontWeight.w500, fontSize: 11.sp))),
                ],
              ),
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(children: [
                  AppShimmerView(child: Image.asset(AppIcons.giftIcon, height: 14.h, width: 14.w)),
                  SizedBox(width: 6.w),
                  AppShimmerView(child: Text("   Dianne Dianne   ", style: textTheme?.copyWith(fontSize: 11.sp, fontWeight: FontWeight.w500)))
                ]),
                SizedBox(height: 6.h),
                Row(
                    children: [
                      AppShimmerView(
                        child: Image.asset(
                            AppIcons.verifiedCheck, color: AppTheme.color407435,
                            height: 10.h,
                            width: 10.w),
                      ),
                      SizedBox(width: 6.w),
                      AppShimmerView(
                        child: Text('Claimed', style: textTheme?.copyWith(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.primaryColor)),
                      )
                    ],
                  ),
              ],
            ),
            SizedBox(width: 6.w),
          ],
        ),
      ),
    );
  }
}