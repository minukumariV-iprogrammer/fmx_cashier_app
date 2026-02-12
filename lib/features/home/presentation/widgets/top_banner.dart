import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/di/service_locator.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../core/constants/constant.dart';
import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/notification/models/notification_model.dart';
import '../../../../core/notification/notification_service.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/utils/helper.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../../../profile/presentation/helper/show_location.dart';
import '../cubit/wallet/get_wallet_cubit.dart';

class TopBannerView extends StatelessWidget {
  const TopBannerView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<GetWalletCubit>(
    create: (_) => sl<GetWalletCubit>(),
    child: const TopBannerSection(),
  );
}

class TopBannerSection extends StatefulWidget {
  const TopBannerSection({super.key});

  @override
  State<TopBannerSection> createState() => _TopBannerSectionState();
}

Future<int> _calculateUnshownCount(List<NotificationModel> notifications) async {
  final readData = sl<ReadSecureDataUseCase>();
  int count = 0;
  
  for (final notification in notifications) {
    if (notification.isShown) continue;

    if (notification.notificationType == Constant.notiSpin &&
        notification.spinConfigId != null &&
        notification.spinConfigId!.isNotEmpty) {
      final spinPlayed = await readData(
        key: SharedPreferenceKeys.spinPlayed(notification.spinConfigId!),
      );
      if (spinPlayed == 'true') continue;
    }
    count++;
  }
  
  return count;
}


class _TopBannerSectionState extends State<TopBannerSection> with RouteAware{

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      routeObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    context.read<GetWalletCubit>().getWallet();
  }
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<int>(
      valueListenable: sl<ValueNotifier<int>>(instanceName: Constant.cityChangeNotifier),
        builder: (context,value,_) {
        context.read<GetWalletCubit>().getWallet();
          return Stack(
            children: [
              Container(height: 275.h, color : Colors.transparent,width: double.infinity),
              Positioned(
                top: 170.h,
                left: 0,
                right: 0,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      'assets/images/top_banner_bg1.webp',
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                    InkWell(
                      onTap: () => context.push(AppRoutes.myRewards),
                      child: Container(
                        margin: EdgeInsets.only(top: 39.h),
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: AppTheme.black,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            children: [
                              const TextSpan(text: 'Convert coins to cash. '),
                              TextSpan(
                                text: 'Redeem Now',
                                style: Theme.of(
                                  context,
                                ).textTheme.labelMedium?.copyWith(

                                  color: AppTheme.primaryColor,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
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
                          _buildHeader(),
                          SizedBox(height: 14.h),
                          _buildBannerCard(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        }
    );

  Widget _buildHeader() => BlocBuilder<GetWalletCubit, GetWalletState>(
      builder: (context, state) => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                InkWell(
                  onTap: () {
                    context.push(AppRoutes.userProfile);
                  },
                  child: Center(
                    child: state is GetWalletSuccessState && state.walletEntity.profileImage.isNotEmpty
                    ? ClipRRect(
                    //  borderRadius: BorderRadiusGeometry.circular(100),
                      child: CustomNetworkImage(
                        height: 40.h,
                        width: 40.h,
                        imageUrl: state.walletEntity.profileImage,
                      ),
                    )
                    : Container(
                        height: 40.h,
                        width: 40.h,
                        decoration: const BoxDecoration(
                          color: Colors.grey,
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage('assets/images/profile_image.webp'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                  ),
                ),
                SizedBox(width: 6.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                  state is GetWalletLoadingState ? 'Loading...' : state is GetWalletSuccessState ? state.walletEntity.userName.capitalize() : '--',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppTheme.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Row(
                      children: [
                        InkWell(
                          onTap: () => ShowLocation.showLocationSheet(
                              isDismissible: true,
                              context: context, onSave: (userProfile) async {
                            },
                          ),
                          child: Text(
                            state is GetWalletLoadingState ? 'Loading...' : state is GetWalletSuccessState ? state.walletEntity.cityName.capitalize() : "--",
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppTheme.white,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(width: 3.w),
                        Icon(
                          Icons.keyboard_arrow_down,
                          color: AppTheme.white,
                          size: 12.h,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                InkWell(
                    onTap: () {
                      context.push(AppRoutes.searchHomePage);
                    },
                    child: Image.asset('assets/images/search.webp', height: 16.h, width: 16.h)),
                SizedBox(width: 16.w),
                InkWell(
                  onTap: () {
                    context.push(AppRoutes.notifications);
                  },
                  child: ValueListenableBuilder<List<NotificationModel>>(
                    valueListenable: notificationNotifier,
                    builder: (context, value, child) {
                      // Use FutureBuilder to check spin played status for spin notifications
                      return FutureBuilder<int>(
                        future: _calculateUnshownCount(value),
                        builder: (context, snapshot) {
                          final unshownCount = snapshot.data ?? 
                              value.where((n) => !n.isShown).length; // Fallback count
                          return Stack(
                            clipBehavior: Clip.none,
                            children: [
                              // Your original bell icon
                              Image.asset(
                                'assets/images/bell.webp',
                                height: 16.h,
                                width: 16.h,
                              ),
                              if (unshownCount > 0)
                                Positioned(
                                  top: -8,
                                  right: -8,
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: const BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    constraints: const BoxConstraints(
                                      minWidth: 16,
                                      minHeight: 16,
                                    ),
                                    child: Center(
                                      child: Text(
                                        '$unshownCount',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                )
              ],
            ),
          ],
        ),
    );

  Widget _buildBannerCard() => BlocBuilder<GetWalletCubit, GetWalletState>(
      builder: (context, state) => Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            image: const DecorationImage(
              image: AssetImage('assets/images/top_banner_container.webp'),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            height: 115.h,
            padding: EdgeInsets.symmetric(vertical: 19.h, horizontal: 15.w),
            child: Center(
              child:
                  state is GetWalletLoadingState
                      ? _loadingStateWidget(context)
                      : state is GetWalletSuccessState
                      ? _loadedStateWidget(context,state)
                      : _loadedStateWidgetOnError(context)
            ),
          ),
        ),
    );

  Widget _loadedStateWidget(BuildContext context,GetWalletSuccessState state) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildStatTile(
          context: context,
          imagePath: 'assets/images/fayda_coupons.webp',
          title: 'Fayda Coupons',
          value: Helper.formatToText(state.walletEntity.faydaCoupons),
          state: state,
          onTap: ()=> context.push(AppRoutes.couponHistory)
        ),
        SizedBox(width: 7.5.w),
        _verticalDivider(),
        SizedBox(width: 7.5.w),
        _buildStatTile(
          context: context,
          imagePath: 'assets/images/fayda_coins.webp',
          title: 'Fayda Coins',
          value: Helper.formatToText(state.walletEntity.faydaCoins + state.walletEntity.currentLockedCoins),
          state: state,
          onTap: () => context.push(AppRoutes.myRewards)
        ),
        SizedBox(width: 7.5.w),
        _verticalDivider(),
        SizedBox(width: 7.5.w),
        _buildStatTile(
          context: context,
          imagePath: 'assets/images/earned_cash.webp',
          title: 'Lifetime Cash',
          value: '₹${Helper.formatToText(state.walletEntity.lifetimeCash)}',
          state: state,
          onTap: (){}
        ),
      ],
    );

  Widget _loadedStateWidgetOnError(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      _buildStatTile(
          context: context,
          imagePath: 'assets/images/fayda_coupons.webp',
          title: 'Fayda Coupons',
          value: "--",
          onTap: ()=> context.push(AppRoutes.couponHistory)
      ),
      SizedBox(width: 7.5.w),
      _verticalDivider(),
      SizedBox(width: 7.5.w),
      _buildStatTile(
          context: context,
          imagePath: 'assets/images/fayda_coins.webp',
          title: 'Fayda Coins',
          value: "--",
          onTap: (){}
      ),
      SizedBox(width: 7.5.w),
      _verticalDivider(),
      SizedBox(width: 7.5.w),
      _buildStatTile(
          context: context,
          imagePath: 'assets/images/earned_cash.webp',
          title: 'Lifetime Cash',
          value: '₹--',
          onTap: (){}
      ),
    ],
  );


  Widget _loadingStateWidget(BuildContext context) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildStatTileShimmer(
          context: context,
          imagePath: 'assets/images/fayda_coupons.webp',
          title: 'FaydaCoupons',

          // value: '12',
        ),
        SizedBox(width: 7.5.w),
        _verticalDivider(),
        SizedBox(width: 7.5.w),
        _buildStatTileShimmer(
          context: context,
          imagePath: 'assets/images/fayda_coins.webp',
          title: 'Fayda Coins',

          // value: '20',
        ),
        SizedBox(width: 7.5.w),
        _verticalDivider(),
        SizedBox(width: 7.5.w),
        _buildStatTileShimmer(
          context: context,
          imagePath: 'assets/images/earned_cash.webp',
          title: 'Lifetime Cash',

          // value: '₹15',
        ),
      ],
    );

  Widget _buildStatTile({
    required BuildContext context,
    required String imagePath,
    required String title,
    required String value,
    GetWalletSuccessState? state,
    required VoidCallback onTap,
  }) => InkWell(
    onTap: () => context.push(AppRoutes.myRewards),
      child: Container(
        alignment: Alignment.center,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(imagePath, height: 32.w, width: 32.h),
            Text(
              value,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppTheme.white,
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            Row(
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(

                    color: AppTheme.white,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_right,
                  color: AppTheme.white,
                  size: 11.h,
                ),
              ],
            ),
          ],
        ),
      ),
    );

  Widget _buildStatTileShimmer({
    required BuildContext context,
    required String imagePath,
    required String title,
  }) => Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Image.asset(imagePath, height: 31.5.w, width: 33.h),
          // state.productDetailsStatus == DealStatus.loading
          SizedBox(
            width: 20.h,
            height: 20.h,
            child: const CircularProgressIndicator(
              strokeWidth: 1,
              color: AppTheme.white,
            ),
          ),

          Row(
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(

                  color: AppTheme.white,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Icon(
                Icons.keyboard_arrow_right,
                color: AppTheme.white,
                size: 12.h,
              ),
            ],
          ),
        ],
      ),
    );

  Widget _verticalDivider() => Container(
      width: 1.w,
      height: double.infinity,
      color: AppTheme.greyText.withValues(alpha: 0.6),
    );
}