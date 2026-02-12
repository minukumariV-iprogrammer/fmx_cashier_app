import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../../../pay/presentation/widgets/verification_popup.dart';
import '../bloc/my_rewards_bloc.dart';
import '../widgets/rewards_banner.dart';
import '../widgets/rewards_item.dart';

class MyRewardsScreen extends StatelessWidget {
  const MyRewardsScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<MyRewardsBloc>(
    create: (_) => sl<MyRewardsBloc>()..add(const LoadRewardsHistory(page: 1, limit: 10)),
    child: const MyRewardsView(),
  );
}

class MyRewardsView extends StatefulWidget {
  const MyRewardsView({super.key});

  @override
  State<MyRewardsView> createState() => _MyRewardsViewState();
}

class _MyRewardsViewState extends State<MyRewardsView> with RouteAware {
  final ScrollController _scrollController = ScrollController();
  int _currentPage = 1;
  final int _limit = 10;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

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
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didPopNext() {
    _currentPage = 1;
    context.read<MyRewardsBloc>().add(const LoadRewardsHistory(page: 1, limit: 10));
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      final state = context.read<MyRewardsBloc>().state;
      if (state is MyRewardsLoaded && !state.hasReachedMax) {
        _currentPage++;
        context.read<MyRewardsBloc>().add(
          LoadMoreRewardsHistory(page: _currentPage, limit: _limit),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) => ScreenWrapper(
    backgroundColor: AppTheme.backgroundColor,
    floatingActionButton: FloatingActionButton(
      elevation: 4,
      onPressed: () async {
        final readData = sl<ReadSecureDataUseCase>();
        final kycStatus = await readData(key: SharedPreferenceKeys.kycStatus);
        final name = await readData(key: SharedPreferenceKeys.userName);
        final pan = await readData(key: SharedPreferenceKeys.userPan);
        final email = await readData(key: SharedPreferenceKeys.userEmail);
        final dateOfBirth = await readData(key: SharedPreferenceKeys.userDateOfBirth);
        final walletExists = await readData(key: SharedPreferenceKeys.walletExists);

        if (walletExists == "true") {
          if (kycStatus == "0" || kycStatus == "") {
            if (context.mounted) {
              showDialog(
                context: context,
                builder: (BuildContext context) => const VerificationPopup(type: "kyc", walletExist: true),
              );
            }
          } else {
            if (context.mounted) {
              context.push(AppRoutes.pay);
            }
          }
        } else {
          if (name == null || pan == null || email == null || dateOfBirth == null || name.isEmpty || pan.isEmpty || email.isEmpty || dateOfBirth.isEmpty) {
            if (context.mounted) {
              showDialog(
                context: context,
                builder: (BuildContext context) => const VerificationPopup(type: "verification", walletExist: false),
              );
            }
          } else {
            if (kycStatus == "0" || kycStatus == "") {
              if (context.mounted) {
                showDialog(
                  context: context,
                  builder: (BuildContext context) => const VerificationPopup(type: "kyc", walletExist: false),
                );
              }
            }
          }
        }
      },
      enableFeedback: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [
              AppTheme.primaryLightColor,
              AppTheme.primaryDarkColor
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Text(
            "Pay",
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
      ),
    ),
    child: BlocBuilder<MyRewardsBloc, MyRewardsState>(
      builder: (context, state) => SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              const RewardsBanner(),
              Padding(
                padding: EdgeInsets.only(left: 10.w, right: 10.w),
                child: _buildRewardsList(state),
              ),
              const NeedHelpCard(),
              SizedBox(height: 10.h),
              const AppFooter(),
            ],
          ),
        ),
    ),
  );

  Widget _buildRewardsList(MyRewardsState state) {
    if (state is MyRewardsLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    } else if (state is MyRewardsError) {
      return Center(
        child: Column(
          children: [
            Text(
              'Error: ${state.message}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: 16.h),
            ElevatedButton(
              onPressed: () {
                context.read<MyRewardsBloc>().add(const LoadRewardsHistory(page: 1, limit: 10));
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    } else if (state is MyRewardsLoaded || state is MyRewardsLoadingMore) {
      final rewardsHistory = state is MyRewardsLoaded 
          ? state.rewardsHistory 
          : (state as MyRewardsLoadingMore).rewardsHistory;
      
      if (rewardsHistory.items.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 45.h),
              Image.asset(
                AppAssets.empty,
                height: 100.h,
                width: 100.w,
              ),
              SizedBox(height: 16.h),
              Text('No Rewards Exist',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.textBlack,
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: 45.h),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: rewardsHistory.items.length + (state is MyRewardsLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= rewardsHistory.items.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: CircularProgressIndicator(),
              ),
            );
          }
          
          return RewardsItem(rewardItem: rewardsHistory.items[index]);
        },
      );
    }
    
    return const SizedBox.shrink();
  }
}