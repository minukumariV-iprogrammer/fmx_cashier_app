import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../../core/di/service_locator.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../core/constants/constant.dart';
import '../../../../core/extension/date_extensions.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../../../profile/presentation/widgets/count_down_time.dart';
import '../../domain/entities/promotions_details_entity.dart';
import '../bloc/deal/deals_bloc.dart';
import '../bloc/deal/deals_event.dart';
import '../bloc/deal/deals_state.dart';
import '../cubit/favorite/favorite_cubit.dart';
import '../widgets/product_detail_shimmer.dart';

class ProductDetailsView extends StatelessWidget {
  final String productId;
  const ProductDetailsView({required this.productId, super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
      providers: [
        BlocProvider<DealBloc>(create: (_) => sl<DealBloc>()..add(FetchPromotionDetails("1", productId.toString()))),
        BlocProvider(create: (context) => sl<FavoriteCubit>()),
      ],
      child: const DealsDetailPage(),
);
}

class DealsDetailPage extends StatelessWidget {
  const DealsDetailPage({super.key});

  @override
  Widget build(BuildContext context) => ScreenWrapper(
      bottomNavigationBar:  BlocBuilder<DealBloc, DealState>(
        builder: (context, state) => switch(state){
            DealLoadingState() => const SizedBox.shrink(),
            PromotionsDetailsLoadedState(promotionsEntity: final entity) => _ActionButtons(
                entity.isFavorite,
                entity.promotionId,entity.storeId,context),
          _ => const SizedBox.shrink(),
          },
      ),
      child: BlocBuilder<DealBloc, DealState>(
        builder: (context, state) => switch (state) {
            DealLoadingState() => const Center(child: ProductDetailShimmer()),
            PromotionsDetailsLoadedState(promotionsEntity: final entity) => _buildContent(context, entity),
            DealStoreError() => const SizedBox.shrink(),
            _ => const SizedBox.shrink(),
          },
      ),
    );

  Widget _buildContent(
      BuildContext context, PromotionsDetailsEntity? entity) {
    if (entity == null) {
      return const Center(child: Text('Details not available.'));
    }
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: Column(
        children: [
          _ImageCarousel(entity: entity),
          _ProductDetails(entity: entity),
          _InfoSections(sections: entity.sections),
          const NeedHelpCard(),
          SizedBox(height: 18.h),
          const AppFooter(),
          SizedBox(height: MediaQuery.viewPaddingOf(context).bottom + 20.h),
        ],
      ),
    );
  }
}

class _ImageCarousel extends StatefulWidget {
  final PromotionsDetailsEntity entity;
  const _ImageCarousel({required this.entity});

  @override
  State<_ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<_ImageCarousel> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _pageController.addListener(() {
      if (mounted) {
        final newPage = _pageController.page?.round() ?? 0;
        if (_currentPage != newPage) {
          setState(() {
            _currentPage = newPage;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 390.w,
    child: Stack(
      children: [
        PageView.builder(
          controller: _pageController,
          itemCount: widget.entity.imageUrls.length,
          itemBuilder: (context, index) => Image.network(
            "${ApiConstants.s3BucketPathWithoutSlash}${widget.entity.imageUrls[index]}",
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Center(
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                      : null,
                ),
              );
            },
            errorBuilder: (context, exception, stackTrace) => Image.asset(
              'assets/images/no_image.webp',
              fit: BoxFit.cover,
            ),
          ),
        ),
        _buildTopIcons(context),
        if (widget.entity.imageUrls.length > 1)
          Positioned(
            bottom: 55.h,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children:
              List.generate(widget.entity.imageUrls.length, (index) => Container(
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                width: 8.w,
                height: 8.w,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? AppTheme.white
                      : AppTheme.greyText,
                  borderRadius: BorderRadius.circular(4.w),
                ),
              )),
            ),
          ),
        _buildLocationIcon(),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: _DealBanner(
            dealType: widget.entity.dealType,
            expiryDate: widget.entity.expiryDate,
            validUntil: widget.entity.validUntil,
            show: !widget.entity.soldOut,
          ),
        ),
      ],
    ),
  );

  Widget _buildTopIcons(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 19.w, vertical: 20.h),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () => Navigator.of(context).pop(), // Added back functionality
          child: Image.asset(
            'assets/images/arrow-left.webp',
            height: 20.h,
            width: 20.w,
            color: AppTheme.white,
          ),
        ),
        SizedBox(
          height: 38.h,
          width: 54.w,
          child: Image.asset(
            'assets/images/tag.webp',
            height: 28.h,
            width: 54.w,
          ),
        ),
      ],
    ),
  );

  Widget _buildLocationIcon() => Positioned(
    bottom: 55.h,
    right: 20.w,
    child: SizedBox(
      height: 64.h,
      width: 64.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppTheme.black,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFFFAB00),width: 1.5.w),
            ),
            child: ClipRRect(
             // borderRadius: 50.r,
              child: Image.network(
                height: 64.h,
                width: 64.h,
                "${ApiConstants.s3BucketPathWithoutSlash}${widget.entity.storeLogo}",
                fit: BoxFit.cover,
                // Loading and error builders for a better user experience
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey[300],
                  child: const Icon(Icons.store, color: Colors.grey, size: 50),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              height: 24.h,
              width: 24.w,
              decoration: BoxDecoration(
                color: AppTheme.black,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFFFAB00),width: 1.5.w),
              ),
              child: Center(
                child: Image.asset(
                  'assets/images/location.webp',
                  height: 11.88.h,
                  width: 11.88.w,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}


class _DealBanner extends StatelessWidget {
  final String dealType;
  final String? expiryDate;
  final String? validUntil;
  final bool show;

  const _DealBanner({required this.dealType, this.expiryDate, this.validUntil,required this.show});

  @override
  Widget build(BuildContext context) {
    final type = dealType.toLowerCase();
    switch (type) {
      case Constant.hotDeals:
        return _buildBanner(
          context: context,
          color: AppTheme.colorEBFF00,
          icon: 'assets/images/hot_deal.webp',
          title: 'HOT DEAL',
          trailing: _buildStaticDate(context, validUntil ?? "",),
        );
      case Constant.shopNow:
        return _buildBanner(
          context: context,
          color: AppTheme.color69FF48,
          icon: 'assets/images/shop_now.webp',
          title: 'SHOP NOW',
          trailing: show ? _buildCountdownTimer(context, validUntil) : null,
        );
      case Constant.newArrivals:
        return _buildBanner(
          context: context,
          color: AppTheme.colorFF3FA6,
          icon: 'assets/images/new_arrivals.webp',
          title: 'NEW ARRIVAL',
        );
      default:
        return const SizedBox.shrink(); // Handle unknown deal types
    }
  }

  Widget _buildBanner({
    required BuildContext context,
    required Color color,
    required String icon,
    required String title,
    Widget? trailing,
  }) => Container(
      color: color,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(icon, height: 20.h, width: 12.w),
              SizedBox(width: 8.w),
              Text(
                title,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.color001246,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          if (trailing != null) trailing,
        ],
      ),
    );

  Widget _buildStaticDate(BuildContext context, String date) => Row(
      children: [
        Image.asset(
          'assets/images/clock_icon.webp',
          height: 12.h,
          width: 12.w,
          color: AppTheme.black,
        ),
        SizedBox(width: 8.w),
        Text(
          date.toFormattedDateToDayMonth(),
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppTheme.color001246,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );

  Widget _buildCountdownTimer(BuildContext context, String? expiryDate) {
    DateTime? validUntilDate;
    if (expiryDate != null && expiryDate.isNotEmpty) {
      try {
        validUntilDate = DateFormat('yyyy-M-d').parse(expiryDate);
      } catch (_) {
      }
    }

    // If the date is invalid OR has already passed, show nothing.
    if (validUntilDate == null) {
      return const SizedBox.shrink();
    }

    // If the date is valid and in the future, build the timer UI.
    return Row(
      children: [
        Image.asset('assets/images/timer.webp',
            height: 10.h, width: 7.3.w, color: AppTheme.black),
        SizedBox(width: 6.w),
        CountdownTimer(
          validUntil: expiryDate,
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppTheme.black,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _ProductDetails extends StatelessWidget {
  final PromotionsDetailsEntity entity;
  const _ProductDetails({required this.entity});

  @override
  Widget build(BuildContext context) => Padding(
      padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            entity.storeName.capitalize(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: AppTheme.textPrimaryColor,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: AppTheme.colorEEEEEE,
                ),
                child: Text(
                  entity.categoryName.capitalize(),
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppTheme.textPrimaryColor,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              SizedBox(width: 10.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: AppTheme.colorEEEEEE, width: 1.w),
                  color: Colors.white,
                ),
                child: Text(
                  "Deal-${entity.dealId}",
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppTheme.textPrimaryColor,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(
            entity.productName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: AppTheme.textColor,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 6.h),
          _buildPriceInfo(context),
          SizedBox(height: 15.h),
          if (entity.cashBack != "" && double.parse(entity.cashBack) > 0.0)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: AppTheme.color3ABE19.withValues(alpha:0.12),
                border: Border.all(color: AppTheme.color6AC259),
              ),
              child: Text(
                "+${entity.cashBack}${(entity.cashBackType == "value" ? "" : "%")} Cashback",
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.color6AC259,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          SizedBox(height: 12.h),
          _buildFinalPrice(context),
          SizedBox(height: 10.h),
        ],
      ),
    );

  Widget _buildPriceInfo(BuildContext context) => Row(
      children: [
        Visibility(
          visible: double.parse(entity.discountedPrice) > 0.0,
          child: Text(
            "Pay ₹${entity.discountedPrice}",
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.textPrimaryColor,
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(width: 5.w),
        Visibility(
          visible: double.parse(entity.originalPrice) > 0.0,
          child: Text(
            '₹${entity.originalPrice}',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              decoration: double.parse(entity.discountedPrice ?? "0") > 0 ? TextDecoration.lineThrough : TextDecoration.none,
              decorationColor: AppTheme.greyText,
              decorationThickness: 1.h,
              color: AppTheme.greyText,
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(width: 5.w),
        Visibility(
          visible: double.parse(entity.discountPercentage) > 0.0,
          child: Text(
            "${entity.discountPercentage}% off",
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.color6AC259,
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );

  Widget _buildFinalPrice(BuildContext context) => Row(
      children: [
        Visibility(
          visible: double.parse(entity.finalPrice) > 0.0,
          child: Text(
            "Final Price",
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.primaryColor,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(width: 2.w),
        Visibility(
          visible: double.parse(entity.finalPrice) > 0.0,
          child: Text(
            "₹${entity.finalPrice}",
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.primaryColor,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Visibility(
            visible: double.parse(entity.finalPrice) > 0.0,
            child: SizedBox(width: 8.h)),
        Visibility(
          visible: double.parse(entity.finalPrice) > 0.0 && entity.soldOut,
          child: Container(
            height: 12.h,
            width: 1,
            color: AppTheme.primaryColor,
          ),
        ),
        Visibility(
            visible: entity.soldOut,
            child: SizedBox(width: 8.h)),
        Visibility(
          visible: entity.soldOut,
          child: Text(
            "SOLD OUT",
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.colorF95048,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
}
class _InfoSections extends StatefulWidget {
  final List<DealSectionEntity> sections;
  const _InfoSections({required this.sections});

  @override
  State<_InfoSections> createState() => _InfoSectionsState();
}

class _InfoSectionsState extends State<_InfoSections> {
final Set<int> _expandedIndexes = {};

@override
Widget build(BuildContext context) {
  if (widget.sections.isEmpty) {
    return const SizedBox.shrink();
  }

  return ListView.separated(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    padding: EdgeInsets.zero,
    itemCount: widget.sections.length,
    separatorBuilder: (_, e) =>
    const Divider(height: 1, color: AppTheme.colorE5E5E5),
    itemBuilder: (context, index) {
      final item = widget.sections[index];
      final isExpanded = _expandedIndexes.contains(index);

      return Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          onExpansionChanged: (expanded) {
            setState(() {
              expanded
                  ? _expandedIndexes.add(index)
                  : _expandedIndexes.remove(index);
            });
          },

          // ✅ ARROW UP / DOWN
          trailing: Icon(
            isExpanded
                ? Icons.keyboard_arrow_up
                : Icons.keyboard_arrow_down,
            color: AppTheme.greyText,
          ),

          childrenPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

          title: Text(
            item.title,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.textPrimaryColor,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),

          expandedCrossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Visibility(
              visible: item.description.isNotEmpty,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.description,
                  textAlign: TextAlign.left, // ✅ FIXED
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.textBlack,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

            //SizedBox(height: item.content.isNotEmpty ? 8.h : 0),

            Visibility(
              visible: item.content.isNotEmpty,
              child: Html(
                data: item.content,
                style: {
                  "body": Style(
                    color: AppTheme.textBlack,
                    fontSize: FontSize(10.sp),
                    fontWeight: FontWeight.w400,
                    margin: Margins.zero,
                    padding: HtmlPaddings.zero,
                    textAlign: TextAlign.left, // already correct
                    width: Width.auto(),
                  ),
                  "p": Style(
                    margin: Margins.zero,
                    padding: HtmlPaddings.zero,
                  )
                },
              ),
            ),
          ],
        ),
      );
    },
  );
}
}


class _ActionButtons extends StatefulWidget {
  final bool isFavorite ;
  final String dealId;
  final String storeId;
  final BuildContext context;
  const _ActionButtons(this.isFavorite, this.dealId, this.storeId, this.context);

  @override
  State<_ActionButtons> createState() => _ActionButtonsState();
}

class _ActionButtonsState extends State<_ActionButtons> {

  @override
  Widget build(BuildContext context) {
    late var isFavorite = widget.isFavorite;
    return Padding(
      padding: EdgeInsets.only(top:10.h, bottom: MediaQuery.of(context).viewPadding.bottom),
      child: Container(
        padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h, bottom: 8.h),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha:0.1),
              offset: const Offset(0, -4),
              blurRadius: 6,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SizedBox(width: 8.w),
                InkWell(
                  onTap: () {
                    context.read<FavoriteCubit>().setFavorite(widget.dealId,isFavorite);
                  },
                  child: BlocBuilder<FavoriteCubit, FavoriteState>(
                    builder: (context, state) {
                      if(state is FavoriteLoadingState){
                        return Container(
                            padding: EdgeInsets.all(6.h),
                            height: 26.h,
                            width: 27.w,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: const CircularProgressIndicator()
                        );
                      }else if(state is FavoriteSuccessState){
                        isFavorite = state.isFavorite;
                        return Container(
                          padding: EdgeInsets.all(6.h),
                          height: 26.h,
                          width: 27.w,
                          decoration: BoxDecoration(
                            color: state.isFavorite ? AppTheme.colorFE8B00 : AppTheme.color8C8B87,
                            shape: BoxShape.circle,
                          ),
                          child: Image.asset(
                            'assets/images/like_filled.webp',
                            width: 15.w,
                            height: 14.h,
                          ),
                        );
                      }else{
                        return Container(
                          padding: EdgeInsets.all(6.h),
                          height: 26.h,
                          width: 27.w,
                          decoration: BoxDecoration(
                            color: widget.isFavorite ? AppTheme.colorFE8B00 : AppTheme.color8C8B87,
                            shape: BoxShape.circle,
                          ),
                          child: Image.asset(
                            'assets/images/like_filled.webp',
                            width: 15.w,
                            height: 14.h,
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
            InkWell(
              onTap: () {
                context.pushNamed(
                  AppRoutes.storeDetails,
                  pathParameters: {'storeId': widget.storeId},
                );
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.r),
                  color: AppTheme.white,
                  border: Border.all(color: AppTheme.primaryColor),
                ),
                child: Text(
                  "View Store",
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.primaryColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
