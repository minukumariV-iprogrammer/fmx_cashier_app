import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../bloc/view_ad/classified_ads_bloc.dart';
import '../widgets/my_request_job_list_item.dart';
import '../widgets/simmer_my_request_job_list_item.dart';

class ClassifiedAdsMyRequestScreen extends StatefulWidget {
  const ClassifiedAdsMyRequestScreen({super.key});

  @override
  State<ClassifiedAdsMyRequestScreen> createState() => _ClassifiedAdsMyRequestScreenState();
}

class _ClassifiedAdsMyRequestScreenState extends State<ClassifiedAdsMyRequestScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<ClassifiedAdsBloc>().add(const FetchClassifiedAds(Constant.mySelfAds));
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<ClassifiedAdsBloc>().add(const FetchMoreClassifiedAds(Constant.mySelfAds));
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) => ScreenWrapper(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push(AppRoutes.createClassifiedAdScreen);
        },
        label: Text(
          'Post a Job',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: Colors.white,
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        icon: const Icon(Icons.add, color: Colors.white),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 10.h, left: 16.w, right: 16.w, bottom: 10.h),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.arrow_back),
                ),
                Text('My Requests',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.textBlack,
                      fontWeight: FontWeight.w500,
                      fontSize: 13.sp
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  BlocBuilder<ClassifiedAdsBloc, ClassifiedAdsState>(
                    builder: (context, state) {
                      if (state is ClassifiedAdsLoading) {
                        return _buildShimmerList();
                      } else if (state is ClassifiedAdsLoaded) {
                        if (state.ads.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  AppAssets.empty,
                                  height: 100.h,
                                  width: 100.w,
                                ),
                                SizedBox(height: 16.h),
                                Text('No Classified Ads Exist',
                                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppTheme.textBlack,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14.sp,
                                  ),
                                ),
                                SizedBox(height: 16.h),
                              ],
                            ),
                          );
                        }else{
                          return _buildListView(state);
                        }
                      } else if (state is ClassifiedAdsError) {
                        return Center(child: Text(state.message));
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                  const NeedHelpCard(),
                  SizedBox(height: 10.h),
                  const AppFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );

  Widget _buildShimmerList() => ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 8,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) => const SimmerMyRequestJobListItem(),
    );

  Widget _buildListView(ClassifiedAdsLoaded state) => Column(
      children: [
        ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          itemCount: state.ads.length,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) => MyRequestJobListItem(jobAd: state.ads[index]),
        ),
        if (state.isLoadingMore)
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Center(child: CircularProgressIndicator()),
          ),
      ],
    );
}
