import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/presentation/widgets/banner_bottom_indicator_view.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../bloc/view_ad/classified_ads_bloc.dart';
import '../widgets/classified_ads_app_bar.dart';
import '../widgets/job_list_item.dart';
import '../widgets/simmer_job_list_item.dart';

class ClassifiedAdsScreen extends StatefulWidget {
  const ClassifiedAdsScreen({super.key});

  @override
  State<ClassifiedAdsScreen> createState() => _ClassifiedAdsScreenState();
}

class _ClassifiedAdsScreenState extends State<ClassifiedAdsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<ClassifiedAdsBloc>().add(const FetchClassifiedAds(Constant.getAllAds));
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<ClassifiedAdsBloc>().add(const FetchMoreClassifiedAds(Constant.getAllAds));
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
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        icon: const Icon(Icons.add, color: Colors.white),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      child: SingleChildScrollView(
        controller: _scrollController,
        physics: const ClampingScrollPhysics(),
        child: Column(
          children: [
            const ClassifiedAdsAppBar(),
            const BannerBottomIndicatorView(forPage: Constant.bannerClassifiedAdsP1,),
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
                          SizedBox(height: 100.h),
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
                          SizedBox(height: 100.h),
                        ],
                      ),
                    );
                  }else{
                    return _buildListView(state);
                  }
                } else if (state is ClassifiedAdsError) {
                  return const SizedBox.shrink();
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
    );

  Widget _buildShimmerList() => ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 8,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) => const SimmerJobListItem(),
    );

  Widget _buildListView(ClassifiedAdsLoaded state) => Column(
      children: [
        SizedBox(height: 10.h),
        ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          itemCount: state.ads.length,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) => JobListItem(jobAd: state.ads[index]),
        ),
        if (state.isLoadingMore)
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Center(child: CircularProgressIndicator()),
          ),
      ],
    );
}