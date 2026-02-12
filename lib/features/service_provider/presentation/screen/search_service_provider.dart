import 'dart:async';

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
import '../../widgets/service_provider_list.dart';
import '../../widgets/service_provider_list_shimmer.dart';
import '../bloc/view_sp/service_provider_bloc.dart';

class SearchServiceProviderView extends StatelessWidget {
  const SearchServiceProviderView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<ServiceProviderBloc>(),
    child: const SearchServiceProviderScreen(),
  );
}


class SearchServiceProviderScreen extends StatefulWidget {
  const SearchServiceProviderScreen({super.key});

  @override
  State<SearchServiceProviderScreen> createState() =>
      _SearchServiceProviderScreenState();
}

class _SearchServiceProviderScreenState extends State<SearchServiceProviderScreen> {

  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _searchController.addListener(_onSearchChanged);
    // Request focus after the first frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(_focusNode);
    });
  }

  @override
  void dispose() {
    // Always dispose your controllers, focus nodes, and cancel timers!
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _focusNode.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if(_searchController.text.trim().length > 3){
        context.read<ServiceProviderBloc>().add(FetchServiceProviderList(
            Constant.getAllAds,
            searchValue: _searchController.text.trim()
        ));
      }
    });
  }

  void _onScroll() {
    if (_isBottom) {
      if(_searchController.text.trim().length > 3) {
        context.read<ServiceProviderBloc>().add(FetchMoreServiceProviderList(
            Constant.getAllAds, searchValue: _searchController.text.trim()
        ));
      }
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
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: [
            // Custom Search AppBar
            Padding(
              padding: EdgeInsets.only(left: 16.w,right: 16.w,top: 16.h),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      context.pop();
                    },
                    child: const Icon(Icons.arrow_back, color: Colors.black),
                  ),
                  SizedBox(width: 6.w),
                  Expanded(
                    child: BlocBuilder<ServiceProviderBloc, ServiceProviderState>(
                      builder: (context, state) => Container(
                        height: 40.h,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppTheme.white,
                          border: Border.all(color: Colors.black.withOpacity(0.5)),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.only(left: 16.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _searchController,
                                focusNode: _focusNode,
                                decoration: InputDecoration(
                                  fillColor: Colors.transparent,
                                  hintText: "Search by name or service...",
                                  hintStyle: const TextStyle(color: Colors.grey),
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  disabledBorder: InputBorder.none,
                                  isCollapsed: true,
                                  contentPadding: EdgeInsets.symmetric(vertical: 5.h),
                                ),
                                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: AppTheme.black,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            Visibility(
                              visible: _searchController.text.trim().isNotEmpty,
                              child: IconButton(
                                icon: Icon(Icons.clear, color: Colors.red,size: 20.r,),
                                onPressed: () {
                                  _searchController.clear();
                                },
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Content Body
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
                                  SizedBox(height: 16.h,),
                                  Image.asset(
                                    AppAssets.empty,
                                    height: 100.h,
                                    width: 100.w,
                                  ),
                                  SizedBox(height: 16.h),
                                  Text('No Service Exist',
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
                  ],
                ),
              ),
            ),
          ],
        ),
      )
  );

  Widget _listViewWidget(ServiceProviderLoaded state) => Column(
    children: [
      ListView.builder(
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: state.serviceProviderListData.result?.length ?? 0,
        shrinkWrap: true,
        itemBuilder: (context, index) => ServiceProviderListScreen(
          spList: state.serviceProviderListData.result![index],
          isFromMyRequest: false,
          onTap: () {
            context.push(
                AppRoutes.myServiceDetails,
                extra: state.serviceProviderListData.result![index]);
          } ,
        ),
      ),
      if (state.isLoadingMore)
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Center(child: CircularProgressIndicator()),
        ),
    ],
  );
}
