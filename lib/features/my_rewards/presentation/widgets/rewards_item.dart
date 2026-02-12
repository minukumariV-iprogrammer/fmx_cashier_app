import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../domain/entities/rewards_history_item_entity.dart';
import '../helper/reward_helper.dart';

class RewardsItem extends StatelessWidget {
  final RewardsHistoryItemEntity rewardItem;
  const RewardsItem({required this.rewardItem, super.key});

  @override
  Widget build(BuildContext context) => Padding(
      padding: EdgeInsets.all(10.r),
      child: Container(
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ],
          border: Border.all(color: AppTheme.colorCBCED1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  rewardItem.source == "spin" ?
                  AppAssets.coinSpin : rewardItem.source == "purchase" ?
                  AppAssets.coinShop : AppAssets.coinEarn,
                  width: 40.w,
                  height: 40.h,
                ),
                SizedBox(width: 8.w),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:[Row(children: [
                    Text(
                      rewardItem.coins,
                      style: Theme.of(
                        context,
                      ).textTheme.labelMedium?.copyWith(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),),Spacer(),Text(_formatDate(rewardItem.createdAt ?? ""), style: Theme.of(context,).textTheme.labelMedium?.copyWith(fontSize: 11.sp,fontWeight: FontWeight.w500),
                  ),],
                ),
                    Text(
                      rewardItem.sourceLabel, softWrap: true,
                      style: Theme.of(
                        context,
                      ).textTheme.labelMedium?.copyWith(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.color4B4958,
                      ),
                    ),
                    Text(
                      'Transaction ID\n${rewardItem.referenceId ?? 'N/A'}',
                      softWrap: true,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        color: AppTheme.color4B4958,
                      ),
                    ),
                  ],
                ),
              ),
            ],),

            Visibility(
              visible: rewardItem.source != "spin" && rewardItem.source != "promotion" && rewardItem.source != "admin_coin_transfer" && rewardItem.source != "" && rewardItem.source != "lucky_draw" && rewardItem.source != "referral_reward" ,
              child: Column(
                children: [
                  const Divider(),
                  Row(
                    children: [
                      Image.asset(
                        AppIcons.shop,
                        color: AppTheme.colorFF30B0C7,
                        height: 16.h,
                        width: 16.w,
                      ),
                      SizedBox(width: 6.w),
                      Expanded(
                        child:
                        Text(
                          rewardItem.storeLable,
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.color4B4958,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const Divider(),
                ],
              ),
            ),
            _getStatusWidget(context, _getRewardStatus()),
          ],
        ),
      ),
    );

  Widget _getStatusWidget(BuildContext context,RewardStatus status) => Container(
      decoration: BoxDecoration(
        color: getStatusColor(status).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20.r),
      ),
      padding: EdgeInsets.symmetric(horizontal: 8.w,vertical: 5.h),
      margin: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(getStatusText(status),style: Theme.of(context).textTheme.labelMedium?.copyWith(
            fontSize: 10.sp,
            color: getStatusColor(status)
          ),),
          if(status == RewardStatus.received)
          Row(
            children: [
              SizedBox(width: 3.w,),
              Container(width: 1.w,height:11.h,decoration: const BoxDecoration(
                color: AppTheme.color3370FF
              ),),
                SizedBox(width: 3.w,),
              Image.asset(AppAssets.rewardReceived,width: 16.w,height: 16.h,)
            ],
          ),
        ],
      ),
    );

  Color getStatusColor(RewardStatus status){
    switch(status){
      case RewardStatus.ready :
         return AppTheme.color0047CC;
      case RewardStatus.credit:
        return AppTheme.color25BB09;
      case RewardStatus.received:
      return AppTheme.color3370FF;
      case RewardStatus.debit:
       return AppTheme.colorF95048;
      case RewardStatus.failed:
        return AppTheme.colorF95048;
    }
  }
  String getStatusText(RewardStatus status){
    switch(status){
      case RewardStatus.ready :
        return 'Ready to Redeem';
      case RewardStatus.credit:
        return 'Amount Credited to Wallet';
      case RewardStatus.received:
        return 'Received';
      case RewardStatus.debit:
        return "Paid to Store";
      case RewardStatus.failed:
        return "Failed";
    }
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      final formatter = DateFormat('dd MMM | HH:mm');
      return formatter.format(date);
    } catch (e) {
      return 'Invalid Date';
    }
  }

  RewardStatus _getRewardStatus() {
    //  Ready to Redeem : coins credited from MX Store / Purchase
    if (rewardItem.transactionType == 'credit' &&
        rewardItem.source == 'purchase') {
      return RewardStatus.ready;
    }
    if (rewardItem.transactionType == 'credit' &&
        rewardItem.source == 'referral_reward') {
      return RewardStatus.received;
    }
    if (rewardItem.transactionType == "debit") {
      return RewardStatus.debit;
    }
    if (rewardItem.transactionType == "credit") {
      return RewardStatus.credit;
    }
    return RewardStatus.credit;
  }
}
