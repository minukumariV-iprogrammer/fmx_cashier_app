import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/helper.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/how_it_work_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../bloc/reward_calculator_bloc.dart';
import '../widgets/price_input_field.dart';
import '../widgets/searchable_single_select_input.dart';

class RewardCalculatorScreen extends StatelessWidget {
  const RewardCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
      create: (context) => sl<RewardCalculatorBloc>(),
      child: const RewardCalculatorView(),
    );
}

class RewardCalculatorView extends StatelessWidget {

  const RewardCalculatorView({super.key});


  @override
  Widget build(BuildContext context) => ScreenWrapper(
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
                Text('Reward Calculator',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppTheme.textBlack, fontWeight: FontWeight.w500, fontSize: 13.sp)),
                const Spacer(),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: BlocBuilder<RewardCalculatorBloc, RewardCalculatorState>(
                builder: (context, state) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w).copyWith(top: 10.h),
                        child: SearchableSingleSelectInput(
                          labelText: 'Store*',
                          selectedValue: state.selectedStore?.name,
                          onTap: () => _showSearchableSelectSheet(context),
                          hintText: 'Select a store',
                          isRequired: true,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (state.selectedStore != null && state.availableCategories.isNotEmpty) ...[
                              _buildSectionHeader(context: context,icon: Icons.category_outlined, title: 'Select Category'),
                              SizedBox(height: 12.h),
                              Wrap(
                                  spacing: 12.w,
                                  runSpacing: 10.h,
                                  children: List.generate(state.availableCategories.length, (index) {
                                    final category = state.availableCategories[index];
                                    final isSelected = state.selectedCategory == category;
                                    return ChoiceChip(
                                      label: Text(category.label.capitalize()),
                                      showCheckmark: false,
                                      avatar: CustomNetworkImage(imageUrl:category.icon, width: 18.sp,height: 18,isCircular: true,),
                                      selected: isSelected,
                                      onSelected: (bool selected) {
                                        if (selected) {
                                          context.read<RewardCalculatorBloc>().add(CategorySelected(category));
                                        }
                                      },
                                      selectedColor: AppTheme.primaryColor.withValues(alpha: 0.1),
                                      backgroundColor: Colors.white,
                                      labelStyle:Theme.of(context).textTheme.labelSmall?.copyWith(
                                        color: isSelected ? AppTheme.primaryColor : AppTheme.textBlack,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20.r),
                                        side: BorderSide(
                                          color: isSelected
                                              ? AppTheme.primaryColor
                                              : Colors.grey.shade300,
                                        ),
                                      ),
                                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                                    );
                                  })),
                              SizedBox(height: 16.h),
                            ],

                            if (state.selectedCategory != null && state.availableSubCategories.isNotEmpty) ...[
                              _buildSectionHeader(context: context,icon: Icons.view_list_outlined, title: 'Select Subcategory'),
                              SizedBox(height: 12.h),
                              Wrap(
                                  spacing: 12.w,
                                  runSpacing: 10.h,
                                  children: List.generate(state.availableSubCategories.length, (index) {
                                    final subCategory = state.availableSubCategories[index];
                                    final isSelected = state.selectedSubCategory == subCategory;

                                    return ChoiceChip(
                                      label: Text(subCategory.name.capitalize()),
                                      showCheckmark: false,
                                      selected: isSelected,
                                      onSelected: (bool selected) {
                                        if (selected) {
                                          context.read<RewardCalculatorBloc>().add(SubCategorySelected(subCategory));
                                        }
                                      },
                                      selectedColor: AppTheme.primaryColor.withValues(alpha: 0.1),
                                      backgroundColor: Colors.white,
                                      labelStyle:Theme.of(context).textTheme.labelSmall?.copyWith(
                                        color: isSelected ? AppTheme.primaryColor : AppTheme.textBlack,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20.r),
                                        side: BorderSide(
                                          color: isSelected
                                              ? AppTheme.primaryColor
                                              : Colors.grey.shade300,
                                        ),
                                      ),
                                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                                    );
                                  })),
                              SizedBox(height: 16.h),
                            ],
                          ],
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Visibility(
                        visible: state.selectedSubCategory != null,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w).copyWith(top: 16.h),
                          child: const PriceInputField(),
                        ),
                      ),
                      Visibility(
                        visible: state.selectedSubCategory != null,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w).copyWith(top: 16.h),
                          child: _buildBannerCard(),
                        ),
                      ),
                     // SizedBox(height: 10.h),
                      // Padding(
                      //   padding: EdgeInsets.symmetric(horizontal: 16.w),
                      //   child: SizedBox(
                      //     width: double.infinity,
                      //     child: OutlinedButton.icon(
                      //       icon: const Icon(Icons.add_circle_outline),
                      //       onPressed: () {},
                      //       label: const Text('Calculate Rewards on Next Product'),
                      //     ),
                      //   ),
                      // ),
                      SizedBox(height: 10.h),
                      const HowItWorksWidget(),
                      const NeedHelpCard(),
                      SizedBox(height: 16.h),
                      const AppFooter(),
                    ],
                  ),
              ),
            ),
          ),
        ],
      ),
    );

  void _showSearchableSelectSheet(BuildContext context) {
    context.read<RewardCalculatorBloc>().add(const FetchStores(searchQuery: ""));

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (_) => BlocProvider.value(
          value: BlocProvider.of<RewardCalculatorBloc>(context),
          child: const SearchableSheetContent(),
        ),
    );
  }

  Widget _buildSectionHeader({required BuildContext context, required String title, IconData? icon}) => Row(
    children: [
      if (icon != null) ...[
        Icon(icon, color: Colors.grey.shade600, size: 20.sp),
        SizedBox(width: 8.w),
      ],
      Text(
        title,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: AppTheme.textBlack,
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
    ],
  );

  Widget _buildBannerCard() => BlocBuilder<RewardCalculatorBloc, RewardCalculatorState>(
    builder: (context, state) {
      if(state.status == StoreStatus.loading){
        return const Center(child: CircularProgressIndicator());
      }else if(state.status == StoreStatus.failure){
        ToastUtils.showErrorToast();
        return const SizedBox.shrink();
      } else if(state.status == StoreStatus.success){
        return Stack(
          children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(30.r),
                child: Image.asset(
                  'assets/images/deal_header.webp',
                  height: 180.h,
                  width: double.infinity,
                  fit: BoxFit.cover,)),
            Positioned(
              left: 16,
              top: 24,
              child: Text(
                'Gift Voucher Summary',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Positioned(
              right: 16,
              top: 24,
              child: Text(
                Helper.formatToText(state.reward?.faydaCoupons ?? 0),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Container(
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
                        child: state.status == StoreStatus.loading
                            ? _loadingStateWidget(context)
                            : state.status == StoreStatus.success
                            ? _loadedStateWidget(context,state)
                            : const SizedBox()
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }else{
        return const SizedBox.shrink();
      }
    },
  );

  Widget _loadedStateWidget(BuildContext context,RewardCalculatorState state) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      _buildStatTile(
          context: context,
          imagePath: 'assets/images/earned_cash.webp',
          title: 'Product MRP',
          value: '₹${Helper.formatToTextWithoutDecimal(state.reward?.mrp ?? 0)}',
          onTap: (){}
      ),
      SizedBox(width: 7.5.w),
      _verticalDivider(),
      SizedBox(width: 7.5.w),
      _buildStatTile(
          context: context,
          imagePath: 'assets/images/fayda_coupons.webp',
          title: 'Fayda Coupons',
          value: Helper.formatToText(state.reward?.faydaCoupons ?? 0),
          onTap: ()=> context.push(AppRoutes.couponHistory)
      ),
      SizedBox(width: 7.5.w),
      _verticalDivider(),
      SizedBox(width: 7.5.w),
      _buildStatTile(
          context: context,
          imagePath: 'assets/images/fayda_coins.webp',
          title: 'Fayda Coins',
          value: Helper.formatToText(state.reward?.faydaCoins ?? 0),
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
        title: 'Product MRP',
      ),
      SizedBox(width: 7.5.w),
      _verticalDivider(),
      SizedBox(width: 7.5.w),
      _buildStatTileShimmer(
        context: context,
        imagePath: 'assets/images/fayda_coins.webp',
        title: 'Fayda Coupons',
      ),
      SizedBox(width: 7.5.w),
      _verticalDivider(),
      SizedBox(width: 7.5.w),
      _buildStatTileShimmer(
        context: context,
        imagePath: 'assets/images/earned_cash.webp',
        title: 'Fayda Coins',

        // value: '₹15',
      ),
    ],
  );

  Widget _buildStatTile({
    required BuildContext context,
    required String imagePath,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) => Container(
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
        Text(
          title,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppTheme.white,
            fontSize: 10.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );

  Widget _buildStatTileShimmer({
    required BuildContext context,
    required String imagePath,
    required String title,
  }) => Container(
    alignment: Alignment.center,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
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