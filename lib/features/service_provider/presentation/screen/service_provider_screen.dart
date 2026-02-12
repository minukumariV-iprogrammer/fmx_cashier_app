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
import '../../../dashboard/cubit/bottom_nav_cubit.dart';
import '../../../home/domain/entities/category_nav_entity.dart';
import '../../../home/domain/entities/service_category.dart';
import '../../../home/presentation/cubit/service_category/service_categories_cubit.dart';
import '../../../home/presentation/widgets/banner_bottom_indicator_view.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/model_bottom_sheet.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../../domain/entities/service_provider_enitity.dart';
import '../../widgets/cateory_bottom_sheet.dart';
import '../../widgets/service_provider_banner.dart';
import '../../widgets/service_provider_categories.dart';
import '../../widgets/service_provider_category_shimmer.dart';
import '../../widgets/service_provider_list.dart' show ServiceProviderListScreen;
import '../../widgets/service_provider_list_shimmer.dart';
import '../bloc/view_sp/service_provider_bloc.dart';

class ServiceProviderView extends StatelessWidget {
  const ServiceProviderView({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
      providers: [
        BlocProvider<ServiceProviderBloc>(
            create: (_) =>
            sl<ServiceProviderBloc>()
              ..add(FetchServiceProviderList(Constant.getAllAds)),
        ),
        BlocProvider(
          create: (context) =>
          sl<ServiceCategoriesCubit>()
            ..fetchCategories(),
        ),
      ],
      child: const ServiceProviderScreen(),
    );
}


class ServiceProviderScreen extends StatefulWidget {
  const ServiceProviderScreen({super.key});

  @override
  State<ServiceProviderScreen> createState() => _ServiceProviderScreenState();
}

class _ServiceProviderScreenState extends State<ServiceProviderScreen> {

  final _scrollController = ScrollController();
  @override
  void initState() {
    _scrollController.addListener(_onScroll);
    super.initState();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<ServiceProviderBloc>().add(FetchMoreServiceProviderList(Constant.getAllAds));
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<ServiceProviderBloc, ServiceProviderState>(
      builder: (context, state) => ScreenWrapper(
          floatingActionButton: FloatingActionButton.extended(
            // onPressed: () => context.push(AppRoutes.myRole,extra: {  'spList':SpList,  'fromRequest':false,}),
            // onPressed: () => context.push(AppRoutes.myRole,extra: {  'spList':SpList,  'fromRequest':false,}),
            onPressed: () {
              context.push(
                AppRoutes.myRole,
                extra: {
                  'spList':SpList,
                  'fromRequest': false,
                },
              );
            },
            label: Text(
              'Be the one',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: Colors.white,
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            icon: const Icon(Icons.add, color: Colors.white),
            backgroundColor:
                Theme.of(context).colorScheme.primary, // Optional: for styling
          ),
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            padding: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ServiceProviderBanner(),
                const BannerBottomIndicatorView(forPage: Constant.bannerServiceProviderP1),
                SizedBox(height: 10.h),
                BlocBuilder<ServiceCategoriesCubit, ServiceCategoriesState>(
                  builder: (context, state) {
                    if(state is ServiceProviderCategoriesLoading){
                      return const ServiceProviderCategoryShimmer();
                    }
                    else if(state is ServiceProviderCategoriesLoaded){
                      if(state.spCategoryModel.isEmpty){
                        return Center(child: Column(
                          children: [
                            Image.asset(AppAssets.empty,height: 100.h,width: 100.w,),
                            const Text('No Service Exist'),
                          ],
                        ),);
                      }else{
                        return _categoryGridView(state);
                      }
                      //return _categoryWrap(context,state);

                    }
                    return const SizedBox.shrink();
                  }
                ),
                BlocBuilder<ServiceProviderBloc, ServiceProviderState>(
                  builder: (context, state) {
                    if(state is ServiceProviderLoading){
                      return ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: 10,
                          shrinkWrap: true,
                          itemBuilder: (context,index)=> const ServiceProviderListShimmer());
                    }else if(state is ServiceProviderLoaded){
                      return _listViewWidget(state);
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
    );

  // Widget _categoryGridView(ServiceProviderCategoriesLoaded state) {
  //   final List<SPCategoryModel> categories = state.spCategoryModel ?? [];
  //   final showCount = categories.length > 8 ? 8 : categories.length;
  //
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Padding(
  //         padding: EdgeInsets.symmetric(vertical: 12.h,horizontal: 16.w),
  //         child: Text('Categories'.toUpperCase(),style: Theme.of(context).textTheme.labelMedium?.copyWith(
  //           fontSize: 11.sp,
  //           fontWeight: FontWeight.w500
  //         ),),
  //       ),
  //       GridView.builder(
  //         padding: EdgeInsets.symmetric(horizontal: 17.w),
  //         shrinkWrap: true,
  //         itemCount: showCount,
  //         physics: NeverScrollableScrollPhysics(),
  //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
  //           crossAxisCount: 4,
  //           crossAxisSpacing: 20.r,
  //           mainAxisSpacing: 20.r,
  //           mainAxisExtent: 110.h,
  //         ),
  //         itemBuilder: (BuildContext context, int index) {
  //           if (index == 7 && categories.length > 8) {
  //             ServiceCategory spModel = ServiceCategory(
  //               id: "100",
  //               name: 'More',
  //               logo: AppAssets.more,
  //             );
  //             return GestureDetector(
  //               onTap: () {
  //                 showCategoryBottomSheet(context, state.spCategoryModel ?? []);
  //               },
  //               child: ServiceProviderCategories(model: spModel,isLocalAsset: true,),
  //             );
  //           }
  //           return GestureDetector(
  //               onTap: ()=> context.push(AppRoutes.mySpType,extra: {
  //                 'name':state.spCategoryModel![index].name,
  //                 'categoryId':state.spCategoryModel![index].id
  //               }),
  //               child: ServiceProviderCategories(model: state.spCategoryModel![index]));
  //         },
  //       ),
  //     ],
  //   );
  // }
  //
  Widget _categoryGridView(ServiceProviderCategoriesLoaded state) {
    final categories = state.spCategoryModel ?? [];
    final showCount = categories.length >= 8 ? 8 : categories.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Padding(
        //   padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        //   child: Text(
        //     'Categories'.toUpperCase(),
        //     style: Theme.of(context).textTheme.labelMedium?.copyWith(
        //       fontSize: 11.sp,
        //       fontWeight: FontWeight.w500,
        //     ),
        //   ),
        // ),
        Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Categories'.toUpperCase(),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.textPrimaryColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              InkWell(
                onTap: () {
                  showCategoryBottomSheet(
                    context,
                    state.spCategoryModel ?? [],
                    "service",
                  );
                },
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Image.asset(
                    'assets/images/right_arrow.webp',
                    height: 18.h,
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 17.w),
          child: Wrap(
            spacing: 20.r,
            runSpacing: 20.r,
            children: List.generate(showCount, (index) {
              final itemWidth = (MediaQuery.of(context).size.width - (17.w * 2) - (20.r * 3)) / 4;
              if (index == 7 && categories.length >= 8) {
                final spModel = ServiceCategory(
                  id: "100",
                  name: 'More',
                  logo: AppAssets.more,
                );
                return InkWell(
                  onTap: () {
                    showCategoryBottomSheet(context, state.spCategoryModel ?? [],"service");
                  },
                  child: SizedBox(
                    width: itemWidth,
                    child: ServiceProviderCategories(
                      model: spModel,
                      isLocalAsset: true,
                    ),
                  ),
                );
              }

              // Standard category item
              return GestureDetector(
                onTap: () => context.push(AppRoutes.mySpType, extra: {
                  'name': state.spCategoryModel[index].name,
                  'categoryId': state.spCategoryModel[index].id,
                }),
                child: SizedBox(
                  width: itemWidth,
                  child: ServiceProviderCategories(model: state.spCategoryModel[index]),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }


  Widget _listViewWidget(ServiceProviderLoaded state) => Column(
      children: [
        ListView.builder(
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: state.serviceProviderListData.result?.length ?? 0,
          shrinkWrap: true,
          itemBuilder: (context, index) => Column(
              children: [
                // Visibility(
                //   visible: index == 2,
                //   child: _selectCategory(context, stateCategory)),
                ServiceProviderListScreen(
                  spList: state.serviceProviderListData.result![index],
                  isFromMyRequest: false,
                  onTap: () {
                    context.push(
                        AppRoutes.myServiceDetails,
                        extra: state.serviceProviderListData.result![index]);
                  } ,
                ),

              ],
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
