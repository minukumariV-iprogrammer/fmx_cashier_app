import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../bloc/winner/winner_bloc.dart';
import '../widgets/winner_card.dart';


class WinnerScreen extends StatefulWidget {
  const WinnerScreen({super.key});

  @override
  State<WinnerScreen> createState() => _WinnerScreenState();
}

class _WinnerScreenState extends State<WinnerScreen> with WidgetsBindingObserver {
  final _scrollController = ScrollController();
  String eventName = '';
  String eventId = '';
  DateTime eventDate = DateTime.now();
  String prize = '';
  String imageUrl = '';
  num winnerCount = 0;
  String currentUserId = '';
  bool _hasInitialized = false;

  @override
  Future<void> didChangeDependencies() async {
    final state = GoRouterState.of(context);
    final data = state.extra as Map<String, dynamic>;
    eventName = data['eventName'];
    eventId = data['eventId'];
    eventDate =data['eventDate'];
    prize = data['eventPrize'];
    winnerCount = data['eventWinners'];
    imageUrl = data['eventImage'];
    final readData = sl<ReadSecureDataUseCase>();
    currentUserId = await readData(key: SharedPreferenceKeys.userId) ?? "";
    
    if (!_hasInitialized) {
      context.read<WinnerBloc>().add(WinnerInitialFetched(eventId));
      _hasInitialized = true;
    }
    super.didChangeDependencies();
  }


  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }


  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<WinnerBloc>().add( MoreWinnerFetched(eventId));
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed && _hasInitialized) {
      context.read<WinnerBloc>().add(WinnerRefreshFetched(eventId));
    }
  }


  @override
  Widget build(BuildContext context) => ScreenWrapper(
      child: ListView(
        padding: EdgeInsets.zero,
        controller: _scrollController,
        children: [
          Stack(
            children: [
              CustomNetworkImage(
                width: double.infinity,
                height: 231.h,
                imageUrl: imageUrl,
              ),
              Container(
                width: double.infinity,
                height: 100.h,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black87, Colors.transparent],
                  ),
                ),
              ),
              Positioned(
                top: 16.h,
                left: 16.w,
                child: Row(
                  children: [
                    IconButton(onPressed: () => context.pop(), icon: const Icon(Icons.arrow_back,color: AppTheme.white,)),
                    Text(
                      'Winner List',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppTheme.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 13.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Container(
            transform: Matrix4.translationValues(0.0, -40.h, 0.0),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20.r),
                topRight: Radius.circular(20.r),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDrawDetails(context),
                BlocBuilder<WinnerBloc, WinnerState>(
                    builder: (context, state) {
                      if (state is WinnerLoading) {
                        final winnerList = [1,2,3,4,5,6,7,8];
                        return Padding(
                          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                          child: Column(
                            children: winnerList.asMap().entries.map((entry) {
                              final index = entry.key;
                              return Padding(
                                padding: EdgeInsets.only(bottom: 12.h),
                                child: WinnerCardShimmer(
                                  rank: index + 1,
                                ),
                              );
                            }).toList(),
                          ),
                        );
                      } else if (state is WinnerLoaded) {
                        return Padding(
                          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                          child: Column(
                            children: state.winnerList.asMap().entries.map((entry) {
                              final index = entry.key;
                              final winner = entry.value;
                              return Padding(
                                padding: EdgeInsets.only(bottom: 12.h),
                                child: WinnerCard(
                                  winner: winner,
                                  rank: index + 1,
                                ),
                              );
                            }).toList(),
                          ),
                        );
                      } else if (state is WinnerFailure) {
                        ToastUtils.showErrorToast(message: state.message);
                        return const SizedBox.shrink();
                      }
                      return const SizedBox.shrink();
                    }
                ),
              ],
            ),
          ),
        ],
      ),
    );

  Widget _buildDrawDetails(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.labelMedium;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 16.w, top: 16.h, right: 16.w),
          child: Text(
            eventName.capitalize(),
            style: textTheme?.copyWith(
                fontSize: 16.sp, fontWeight: FontWeight.w600),
          ),
        ),
        SizedBox(height: 6.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Wrap(
            spacing: 8.w,
            runSpacing: 4.h,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(DateFormat('dd MMM yyyy').format(eventDate), style: textTheme?.copyWith(fontSize: 11.sp, fontWeight: FontWeight.w500)),
              Container(width: 1.5.w, height: 14.h, color: Colors.grey.shade400),
              Text(DateFormat('hh:mm a').format(eventDate), style: textTheme?.copyWith(
                  fontSize: 11.sp, fontWeight: FontWeight.w500)),
              Icon(Icons.circle, size: 5.h, color: AppTheme.greyText),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/images/person_icon.webp', height: 14.h,
                      width: 14.h,
                      color: Colors.black),
                  SizedBox(width: 4.w),
                  Text("$winnerCount Winners", style: textTheme?.copyWith(
                      fontSize: 11.sp, fontWeight: FontWeight.w500)),
                ],
              ),
            ],
          ),
        ),
        const Divider(thickness: 1.5, height: 24),
      ],
    );
  }
}
