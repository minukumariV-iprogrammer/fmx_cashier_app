import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../../widgets/service_provider_list.dart';
import '../../widgets/service_provider_list_shimmer.dart';
import '../bloc/view_sp/service_provider_bloc.dart';


class MyRequestScreen extends StatelessWidget {
  const MyRequestScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<ServiceProviderBloc>(
      create: (_) => sl<ServiceProviderBloc>(),
      child: const MyRequestView(),
    );
}

class MyRequestView extends StatefulWidget {
  const MyRequestView({super.key});

  @override
  State<MyRequestView> createState() => _MyRequestViewState();
}

class _MyRequestViewState extends State<MyRequestView> {
  final _scrollController = ScrollController();
  @override
  void initState() {
    _scrollController.addListener(_onScroll);
    context.read<ServiceProviderBloc>().add(FetchServiceProviderList(Constant.mySelfAds));
    super.initState();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<ServiceProviderBloc>().add(FetchMoreServiceProviderList(Constant.mySelfAds));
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
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 10.h, left: 16.w, right: 16.w,),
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
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              controller: _scrollController,
              child: Column(
                children: [
                  BlocBuilder<ServiceProviderBloc, ServiceProviderState>(
                    builder: (context, state) {
                      if(state is ServiceProviderLoading){
                        return ListView.builder(
                            padding: EdgeInsets.zero,
                            itemCount: 10,
                            shrinkWrap: true,
                            itemBuilder: (context,index)=> const ServiceProviderListShimmer());
                      }else if(state is ServiceProviderLoaded){
                        if (state.serviceProviderListData.result?.isEmpty ?? true) {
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
                                Text('No Requests Exist',
                                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppTheme.textBlack,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }else{
                          return _listViewWidget(state);
                        }
                      }else if(state is ServiceProviderError){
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
          ),
        ],
      ),
    );
}
Widget _listViewWidget(ServiceProviderLoaded state) => Column(
    children: [
      ListView.builder(
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: state.serviceProviderListData.result?.length ?? 0,
        shrinkWrap: true,
        itemBuilder: (context, index) => ServiceProviderListScreen(
            spList: state.serviceProviderListData.result![index],
            isFromMyRequest: true, onTap: () {
              if(state.serviceProviderListData.result![index].status == "Active"){
                context.push(
                  AppRoutes.myServiceDetails,
                  extra: state.serviceProviderListData.result![index],
                );
                return;
              }
          },
          ),
      ),
      if (state.isLoadingMore)
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Center(child: CircularProgressIndicator()),
        ),
    ],
  );