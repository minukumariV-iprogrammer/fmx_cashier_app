import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../../onboarding/presentation/widgets/refer_friend.dart';
import '../../../profile/presentation/helper/show_location.dart';
import '../../../profile/presentation/helper/show_profile_bottom_sheet.dart';
import '../../../spin_the_wheel/presentation/widgets/spin_wheel_dialog.dart';
import '../../../upcoming_event/domain/entities/event_entity.dart';
import '../cubit/fcm/fcm_cubit.dart';
import '../cubit/home_dialogs_cubit.dart';
import '../widgets/banner_bottom_indicator_view.dart';
import '../widgets/classified_ads_view.dart';
import '../widgets/fayda_store_widget.dart';
import '../widgets/feature_item_widget.dart';
import '../widgets/footer_widget.dart';
import '../widgets/how_it_work_widget.dart';
import '../widgets/marketplace_widget.dart';
import '../widgets/need_help_card.dart';
import '../widgets/product_categories_view.dart';
import '../widgets/services_widget.dart';
import '../widgets/top_banner.dart';
import '../widgets/upcoming_event_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<FcmCubit>()),
        BlocProvider(create: (context) => sl<HomeDialogsCubit>()),
      ],
      child: const HomePage(),
    );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ReadSecureDataUseCase _readData = sl<ReadSecureDataUseCase>();
  final notifier = sl<ValueNotifier<int>>(instanceName: Constant.cityChangeNotifier);
  bool _hasCheckedForDialogs = false;

  @override
  void initState() {
    super.initState();
    _checkCityStatus();
  }

  Future<void> _checkCityStatus() async {
    var isCityAdded = false;
    final cityStatus = await _readData(key: SharedPreferenceKeys.userCityId);
    if (cityStatus == '' || cityStatus == null) {
      isCityAdded = false;
    } else {
      isCityAdded = true;
    }
    if(mounted && !isCityAdded){
      SchedulerBinding.instance.addPostFrameCallback((_) {
        ShowLocation.showLocationSheet(
          context: context,
          onSave: (cityEntity) async {},
          isDismissible: false,
        ).then((value) {
          _checkUserStatus();
        });
      });
    }else {
      await _checkUserStatus();
    }
  }

  Future<void> _checkUserStatus() async {
    final userStatus = await _readData(key: SharedPreferenceKeys.newUserKey);
    final remindLater = await _readData(key: SharedPreferenceKeys.personalDetailsRemindLater);

    // Only show personal details bottom sheet if:
    // 1. User is new (newUserKey is 'true' or null)
    // 2. User hasn't clicked "Remind me later" (remindLater is not 'true')
    if ((userStatus == 'true' || userStatus == null) && 
        remindLater != 'true' && 
        mounted) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        ShowProfileBottomSheet.showProfileBottomSheetSheet(
          context: context,
          onSave: (userEntity) async {},
        ).then((value) {
          notifier.value++;
          _checkForDialogs();
        });
      });
    } else {
      _checkForDialogs();
    }
  }

  /// Checks for home page dialogs (spin) using HomeDialogsCubit
  void _checkForDialogs() {
    if (_hasCheckedForDialogs || !mounted) return;
    _hasCheckedForDialogs = true;

    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<HomeDialogsCubit>().checkForDialogs();
      }
    });
  }

  /// Shows the spin wheel dialog
  Future<void> _showSpinWheelDialog(EventEntity event) async {
    if (!mounted) return;
    
    final saveData = sl<SaveSecureDataUseCase>();
    
    await saveData(key: SharedPreferenceKeys.spinConfigId, value: event.id);
    
    if (!mounted) return;
    
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) => SpinWheelDialog(
        spinConfigId: event.id,
        onDismiss: () {
          if (mounted) {
           Future.delayed(const Duration(milliseconds: 1000), () {
              if (mounted) {
                notifier.value++;
              }
            });
          }
        },
      ),
    );

    if (mounted) {
      await Future.delayed(const Duration(milliseconds: 1000));
      notifier.value++;
    }
  }

  Future<void> _onRefresh() async {
    notifier.value++;
  }

  @override
  Widget build(BuildContext context) => BlocListener<HomeDialogsCubit, HomeDialogsState>(
    listener: (context, state) {
      if (state is HomeDialogsShowSpin) {
        _showSpinWheelDialog(state.event);
      }
      // Transaction notifications are now handled globally in MyApp
    },
    child: RefreshIndicator(
      onRefresh: _onRefresh,
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: BlocBuilder<FcmCubit, FcmState>(
          builder: (context, state) {
            context.read<FcmCubit>().listenForTokenChanges();
            return Column(
              children: [
                const TopBannerView(),
                const FeatureListWidget(),
                SizedBox(height: 10.h),
                const BannerBottomIndicatorView(forPage: Constant.bannerForHomeP1),
                SizedBox(height: 10.h),
                const ProductCategoriesView(),
                SizedBox(height: 10.h),
                const FaydaStoreView(),
                SizedBox(height: 10.h),
                const BannerBottomIndicatorView(forPage: Constant.bannerForHomeP2),
                SizedBox(height: 10.h),
                const UpcomingEventView(),
                SizedBox(height: 10.h),
                const ServicesView(),
                SizedBox(height: 10.h),
                const ClassifiedAdsView(),
                SizedBox(height: 10.h),
                const ReferFriend(),
                SizedBox(height: 10.h),
                const MarketPlaceView(),
                const BannerBottomIndicatorView(forPage: Constant.bannerForHomeP3),
                SizedBox(height: 10.h),
                const HowItWorksWidget(content: Column()),
                const NeedHelpCard(),
                SizedBox(height: 16.h),
                const AppFooter(),
                SizedBox(height: MediaQuery.viewPaddingOf(context).bottom + 80.h),
              ],
            );
          },
        ),
      ),
    ),
  );
}
