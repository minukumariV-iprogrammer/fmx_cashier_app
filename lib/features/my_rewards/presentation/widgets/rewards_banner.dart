import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/utils/helper.dart';
import '../../../home/presentation/cubit/wallet/get_wallet_cubit.dart';
import '../../data/models/coin_breakup_model.dart';
import 'breakup_bottom_sheet.dart';

class RewardsBanner extends StatelessWidget {
  const RewardsBanner({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocProvider<GetWalletCubit>(
        create: (_) => sl<GetWalletCubit>()..getWallet(),
        child: const RewardsBannerView(),
      );
}



class RewardsBannerView extends StatefulWidget {
  const RewardsBannerView({super.key});

  @override
  State<RewardsBannerView> createState() => _RewardsBannerViewState();
}

class _RewardsBannerViewState extends State<RewardsBannerView> {
  String? kycStatus = "0";
  num referralCoins = 0;
  num storeCoins = 0;
  num gamesCoins = 0;
  num faydaCoins = 0;

  String? getExpiryDate(GetWalletState state) {
    if (state is GetWalletSuccessState && state.walletEntity.coinsExpiryDate != null) {
      return DateFormat('dd MMM yyyy').format(state.walletEntity.coinsExpiryDate!);
    }
    return null;
  }


  @override
  void initState() {
    super.initState();
    _loadKycStatus();
  }

  Future<void> _loadKycStatus() async {
    final readData = sl<ReadSecureDataUseCase>();
    final status = await readData(key: SharedPreferenceKeys.kycStatus) ?? "0";
    if (mounted) {
      setState(() {
        kycStatus = status;
      });
    }
  }
  @override
  Widget build(BuildContext context) => BlocListener<GetWalletCubit, GetWalletState>(
      listener: (context, state) {
        if (state is GetWalletSuccessState) {
          referralCoins = 0;
          storeCoins = 0;
          gamesCoins = 0;
          faydaCoins = state.walletEntity.faydaCoins;
        }
      },
      child: Stack(
            children: [
              Container(
                  height: 390.h,
                  width: double.infinity,
                  color: Colors.transparent),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Stack(
                  children: [
                    ClipRRect(
                      // borderRadius: BorderRadiusGeometry.only(
                      //   bottomLeft: Radius.circular(20.r),
                      //   bottomRight: Radius.circular(20.r),
                      // ),
                      child: Image.asset(
                        "assets/images/deal_header.webp",
                        height: 380.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 19.h,
                      left: 16.w,
                      right: 16.w,
                      bottom: 16.h,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildHeader(context),
                          SizedBox(height: 14.h),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.all(
                                  Radius.circular(20.r)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _rewardHeader(context),
                                SizedBox(height: 4.h),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      Text(
                                        'KYC Status',
                                        style: Theme
                                            .of(
                                          context,
                                        )
                                            .textTheme
                                            .labelMedium
                                            ?.copyWith(
                                          color: AppTheme.textBlack,
                                          fontSize: 11.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(width: 6.w),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 8.w,
                                            vertical: 4.h),
                                        decoration: BoxDecoration(
                                            color: kycStatus == "0" ? AppTheme
                                                .secondaryLightColor : AppTheme
                                                .color3ABE19,
                                            borderRadius: BorderRadius.circular(
                                                10.r),
                                            boxShadow: [
                                              BoxShadow(
                                                color: (kycStatus == "0"
                                                    ? AppTheme
                                                    .secondaryLightColor
                                                    : AppTheme
                                                    .color3ABE19).withAlpha(2),
                                                spreadRadius: 2,
                                                blurRadius: 5,
                                                offset: const Offset(0, 3),
                                              ),
                                            ]
                                        ),
                                        child: Center(
                                          child: Text(
                                            kycStatus == "0"
                                                ? "KYC Pending"
                                                : "KYC Completed",
                                            textAlign: TextAlign.center,
                                            style: Theme
                                                .of(
                                              context,
                                            )
                                                .textTheme
                                                .labelMedium
                                                ?.copyWith(
                                              color: AppTheme.textBlack,
                                              fontSize: 10.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 6.w),
                                      Text(
                                        'Powered by ',
                                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                          color: AppTheme.greyText,
                                          fontSize: 9.sp,
                                        ),
                                      ),
                                      Text(
                                        'EnKash',
                                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                          color: AppTheme.primaryColor, // or EnKash brand color
                                          fontSize: 11.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                _oxMoneyWidget(context),
                                SizedBox(height: 15.h),
                                Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                                    child: Row(
                                      children: [
                                        InkWell(
                                          onTap: () =>
                                              showBreakUpBottomSheet(context,
                                                  coinBreakupData: CoinBreakupModel(
                                                      referral: referralCoins,
                                                      store: storeCoins,
                                                      games: gamesCoins,
                                                      coins: faydaCoins)),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                'FaydaMX Coins Breakup', style: Theme
                                                  .of(context,)
                                                  .textTheme
                                                  .labelMedium
                                                  ?.copyWith(fontSize: 10.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                              ),
                                              SizedBox(width: 4.w),
                                              Icon(Icons.chevron_right, size: 18.h),
                                            ],
                                          ),
                                        ),
                                        const Spacer(),
                                        BlocBuilder<GetWalletCubit, GetWalletState>(
                                          builder: (context, state) {
                                            final expiryDate = getExpiryDate(state);

                                            if (expiryDate == null) {
                                              return const SizedBox.shrink();
                                            }

                                            final baseTextStyle = Theme.of(context).textTheme.labelSmall?.copyWith(
                                              fontSize: 10.sp,
                                              color: AppTheme.colorDB0700,
                                              fontWeight: FontWeight.w500,
                                            );

                                            return Container(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 12.w,
                                                vertical: 6.h,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.red.withOpacity(0.20),
                                                borderRadius: BorderRadius.circular(20.r),
                                              ),
                                              child: RichText(
                                                text: TextSpan(
                                                  style: baseTextStyle,
                                                  children: [
                                                    const TextSpan(
                                                      text: 'Coins expire on: ',
                                                    ),
                                                    TextSpan(
                                                      text: expiryDate,
                                                      style: baseTextStyle?.copyWith(
                                                        fontWeight: FontWeight.w700
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                SizedBox(height: 15.h),
                              ],
                            ),
                          ),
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
      children: [
        GestureDetector(
          onTap: () => context.pop(),
          child: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        SizedBox(width: 6.w),
        Text(
          'My Rewards',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: 12.sp,
            color: Colors.white,
          ),
        ),
        const Opacity(opacity: 0, child: Icon(Icons.arrow_back, color: Colors.white)),
      ],
    );

  Widget _buildStatTile({
    required String imagePath,
    required String title,
    required String value,
    required BuildContext context,
  }) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(imagePath, height: 31.5.w, width: 33.h),
        Text(
          value,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: AppTheme.color233038,
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Row(
          children: [
            Flexible(
              child: Text(
                title,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppTheme.color233038,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );

  Widget _verticalDivider() => Container(width: 1.w, height: 90.h, color: AppTheme.colorD4D4D4);

  Widget _rewardHeader(BuildContext context) => Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20.r),
          topLeft: Radius.circular(20.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(25), // light shadow
            blurRadius: 6, // soft edges
            offset: const Offset(0, 2), // vertical offset like elevation
          ),
        ],
      ),
      child: BlocBuilder<GetWalletCubit, GetWalletState>(
  builder: (context, state) {
    if(state is GetWalletLoadingState){
      return SizedBox();
    }else if(state is GetWalletSuccessState){
      return Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
            child: Row(
              children: [
                Expanded(
                  child: _buildStatTile(
                    context: context,
                    imagePath: AppIcons.earnedCash,
                    title: 'Total FaydaMX Coins',
                    value: Helper.formatToText(state.walletEntity.faydaCoins + state.walletEntity.currentLockedCoins) ,
                  ),
                ),
                SizedBox(width: 7.w),
                _verticalDivider(),
                SizedBox(width: 7.w),
                Expanded(
                  child: _buildStatTile(
                    context: context,
                    imagePath: AppIcons.successfulOnboard,
                    title: 'Coins under Cooling Period',
                    value: Helper.formatToText(state.walletEntity.currentLockedCoins),
                  ),
                ),
                SizedBox(width: 7.w),
                _verticalDivider(),
                SizedBox(width: 7.w),
                Expanded(
                  child: _buildStatTile(
                    context: context,
                    imagePath: AppAssets.earnedMoney,
                    title: 'Total Earned Money',
                    value: Helper.formatToText(state.walletEntity.lifetimeCash),
                  ),
                ),
                // Text('Hello'),
              ],
            ),
          ),
        ],
      );
    } else {
      return Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
            child: Row(
              children: [

                Expanded(
                  child: _buildStatTile(
                    context: context,
                    imagePath: AppIcons.earnedCash,
                    title: 'Total FaydaMX Coins',
                    value: '--',
                  ),
                ),
                SizedBox(width: 7.w),
                _verticalDivider(),
                SizedBox(width: 7.w),
                Expanded(
                  child: _buildStatTile(
                    context: context,
                    imagePath: AppIcons.successfulOnboard,
                    title: 'Coins under Cooling Period',
                    value: '--',
                  ),
                ),
                SizedBox(width: 7.w),
                _verticalDivider(),
                SizedBox(width: 7.w),
                Expanded(
                  child: _buildStatTile(
                    context: context,
                    imagePath: AppAssets.earnedMoney,
                    title: 'Total Earned Money',
                    value: '--',
                  ),
                ),
                // Text('Hello'),
              ],
            ),
          ),
        ],
      );
    }
  },
),
    );

  Widget _redeemWidget(BuildContext context) => Container(
      margin: EdgeInsets.symmetric(horizontal: 6.r),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.colorFFF6D4, AppTheme.colorFFFFE7],
        ),
        border: Border.all(color: AppTheme.colorD4D4D4),
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  children: [
                    SizedBox(height: 6.h),
                    Image.asset("assets/images/coins.webp", width: 30.w, height: 30.h),
                  ],
                ),
                SizedBox(width: 6.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BlocBuilder<GetWalletCubit, GetWalletState>(
                      builder: (context, state) {
                        if (state is GetWalletSuccessState) {
                          return Text(
                            Helper.formatToText(state.walletEntity.faydaCoins),
                            style: Theme
                                .of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          );
                        }
                        return Text(
                          "0",
                          style: Theme
                              .of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      },
                    ),
                    Text(
                      'Cooling Period Completed (ready for redemption)',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            BlocBuilder<GetWalletCubit, GetWalletState>(
              builder: (context, state) {
                if (state is GetWalletSuccessState) {
                  if((state.walletEntity.otbBalance) > 0){
                    return Column(
                      children: [
                        const Divider(),
                        Text(
                          '₹${Helper.formatToText(state.walletEntity
                              .otbBalance)} credited to your PPI Wallet from last failed transaction. Redeem in your next order.',
                          style: Theme
                              .of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    );
                  }else{
                    return const SizedBox.shrink();
                  }
                }else {
                  return const SizedBox.shrink();
                }
              },
)
          ],
        ),
      ),
    );

  Widget _oxMoneyWidget(BuildContext context) => Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(25), // light shadow
            blurRadius: 6, // soft edges
            offset: const Offset(0, 2), // vertical offset like elevation
          ),
        ],
      ),
      child: Column(
        children: [
          _redeemWidget(context),
        ],
      ),
    );
}
