import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../../../core/constants/constant.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/extension/date_extensions.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../profile/presentation/widgets/count_down_time.dart';
import '../../domain/entities/promotions_entity.dart';
import '../cubit/favorite/favorite_cubit.dart';

class ProductCardWidget extends StatelessWidget {
  final PromotionsEntity promotions;
  const ProductCardWidget({required this.promotions, super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => sl<FavoriteCubit>(),
    child: ProductCardWidgetCard(promotions: promotions,),
  );
}


class ProductCardWidgetCard extends StatefulWidget {
  final PromotionsEntity promotions;
  const ProductCardWidgetCard({required this.promotions, super.key});

  @override
  State<ProductCardWidgetCard> createState() => _ProductCardWidgetCardState();
}

class _ProductCardWidgetCardState extends State<ProductCardWidgetCard> {
  late bool isFavorite = false;
  bool get isSoldOut {
    final soldOutValue = widget.promotions.soldOut;
    return soldOutValue == true ||
        soldOutValue == 1 ||
        soldOutValue == "1" ||
        soldOutValue == "true";
  }
  @override
  Widget build(BuildContext context) {
    isFavorite = widget.promotions.isFavorite;
    return InkWell(
      onTap: () {
        context.pushNamed(
          AppRoutes.productDetails,
          pathParameters: {'productId': widget.promotions.id.toString()},
        );
      },
      child: Container(
        width: 173.w,
        decoration: BoxDecoration(
          color: AppTheme.white,
          boxShadow: [
            BoxShadow(
              color: AppTheme.greyText.withValues(alpha:0.2),
              blurRadius: 2,
              offset: const Offset(0, 2),
            )
          ],
          borderRadius: BorderRadius.circular(10.w),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _imageList(),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.w),
                child: Column(
                  children: [
                    Visibility(
                      visible: widget.promotions.badge.toLowerCase() == Constant.hotDeals,
                      child: _hotDealWidget(),
                    ),
                    Visibility(
                      visible: widget.promotions.badge.toLowerCase() == Constant.shopNow,
                      child: _shopNewWidget(),
                    ),
                    Visibility(
                      visible: widget.promotions.badge.toLowerCase() == Constant.newArrivals,
                      child: _newWidget(),
                    ),
                    SizedBox(height: 6.h),
                    Padding(
                      padding: EdgeInsets.only(left: 8.w,right: 8.w),
                      child: Column(
                        children: [
                          Visibility(
                            visible: widget.promotions.storeName.isNotEmpty,
                            child: Column(
                              children: [
                                Text(
                                  widget.promotions.storeName.capitalize(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                    color: AppTheme.textPrimaryColor,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 6.h),
                              ],
                            ),
                          ),
                          Visibility(
                            visible: widget.promotions.productName.isNotEmpty,
                            child: Column(
                              children: [
                                Text(
                                  widget.promotions.productName.capitalize(),
                                  maxLines: widget.promotions.badge.toLowerCase() == Constant.newArrivals ? 4 : 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                    color: AppTheme.greyText,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 6.h),
                              ],
                            ),
                          ),
                          _commonCardWidget(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imageList() {
    final imageList = widget.promotions.image;
    final pageController = PageController();
    var currentPage = 0;

    return Visibility(
      visible: imageList.isNotEmpty,
      child: StatefulBuilder(
        builder: (context, setState) => Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.r) ,
                  topRight:Radius.circular(10.r)
              ),
              child: SizedBox(
                height: 173.h,
                width: 173.w,
                child: PageView.builder(
                  controller: pageController,
                  itemCount: imageList.length,
                  onPageChanged: (index) {
                    currentPage = index;
                    setState(() {});
                  },
                  itemBuilder: (context, index) => Image.network(
                    // Using a placeholder API as the original is not available
                    "${ApiConstants.s3BucketPathWithoutSlash}${imageList[index]}",
                    fit: BoxFit.cover,
                    loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                    errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) => Image.asset(
                      'assets/images/no_image.webp',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            Visibility(
              visible: imageList.length > 1,
              child: Positioned(
                bottom: 10.h,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(imageList.length, (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: EdgeInsets.only(right: 3.w),
                    width: 5.w,
                    height: 5.w,
                    decoration: BoxDecoration(
                      color:
                      currentPage == index
                          ? AppTheme.white
                          : AppTheme.greyText,
                      borderRadius: BorderRadius.circular(4.w),
                    ),
                  )),
                ),
              ),
            ),
            Positioned(
              top: 10.h,
              left: 0.w,
              child: Image.asset(
                'assets/images/tag.webp',
                fit: BoxFit.cover,
                width: 39.w,
                height: 24.h,
              ),
            ),
            BlocListener<FavoriteCubit, FavoriteState>(
              listener: (context, state) {
                if (state is FavoriteSuccessState) {
                  if (state.isFavorite) {
                    ToastUtils.showSuccessToast(
                      message: "Added to wishlist ",
                    );
                  } else {
                    ToastUtils.showToast(
                      message: "Removed from wishlist",
                    );
                  }
                }
              },child: Positioned(
              top: 10.h,
              right: 10.w,
              child: InkWell(
                onTap: () {
                  context.read<FavoriteCubit>().setFavorite(widget.promotions.id,isFavorite);},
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
                          child: CircularProgressIndicator(strokeWidth: 0.5.w)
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
                          color: isFavorite ? AppTheme.colorFE8B00 : AppTheme.color8C8B87,
                          shape: BoxShape.circle,
                        ),
                        child: Image.asset(
                          'assets/images/like_filled.webp',
                          width: 15.w,
                          height: 14.h,
                        ),
                      );
                    }},
                ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _newWidget() => Container(
    padding: EdgeInsets.symmetric(horizontal: 5.w),
    color: AppTheme.colorFF3FA6,
    child: Row(
      children: [
        Image.asset(
          'assets/images/new_arrivals.webp',
          height: 20.h,
          width: 10.w,
        ),
        SizedBox(width: 2.5.w),
        Text(
          "NEW ARRIVAL",
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: AppTheme.color001246,
            fontSize: 10.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );

  Widget _hotDealWidget() => Container(
    padding: EdgeInsets.symmetric(horizontal: 5.w),
    color: AppTheme.colorEBFF00,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Image.asset(
              'assets/images/hot_deal.webp',
              height: 20.h,
              width: 12.w,
            ),
            SizedBox(width: 4.w),
            Text(
              "HOT DEAL",
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppTheme.color001246,
                fontSize: 8.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        Visibility(
          visible: (widget.promotions.validUntil?.isNotEmpty ?? false) && !isSoldOut,
          child: Row(
            children: [
              Image.asset(
                'assets/images/clock_icon.webp',
                height: 12.h,
                width: 12.w,
                color: AppTheme.black,
              ),
              SizedBox(width: 8.w),
              Text(
                widget.promotions.validUntil!.toFormattedDateToDayMonth(),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.black,
                  fontSize: 7.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
  Widget _shopNewWidget() => Container(
    padding: EdgeInsets.symmetric(horizontal: 5.w),
    color: AppTheme.color69FF48,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Image.asset(
              'assets/images/shop_now.webp',
              height: 20.h,
              width: 10.w,
            ),
            SizedBox(width: 4.w),
            Text(
              "SHOP NOW",
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppTheme.color001246,
                fontSize: 8.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        // TIMER COMPLETELY REMOVED WHEN SOLD OUT
        if ((widget.promotions.validUntil?.isNotEmpty ?? false) && !isSoldOut)
          _buildCountdownTimer(context, widget.promotions.validUntil),
      ],
    ),
  );
  Widget _buildCountdownTimer(BuildContext context, String? expiryDate) {
    final DateTime? validUntilDate = DateTime.tryParse(expiryDate ?? '');
    if (validUntilDate == null) {
      return const SizedBox.shrink();
    }
    if (validUntilDate.isBefore(DateTime.now())) {
      return const SizedBox.shrink();
    }
    return Row(
      children: [
        Image.asset('assets/images/timer.webp',
            height: 10.h, width: 7.3.w, color: AppTheme.black),
        SizedBox(width: 6.w),
        CountdownTimer(
          validUntil: expiryDate,
          textStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: AppTheme.black,
            fontSize: 10.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _commonCardWidget() => Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Visibility(
            visible: (double.parse(widget.promotions.discountedPrice ?? "0")) > 0,
            child: Row(
              children: [
                Text(
                  "Pay",
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.textPrimaryColor,
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 2.w),
                Text(
                  "₹${widget.promotions.discountedPrice}",
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.textPrimaryColor,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 5.w),
          Visibility(
            visible: (double.parse(widget.promotions.mrpPrice ?? "0")) > 0,
            child: Text(
              "₹${widget.promotions.mrpPrice}",
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                decoration: double.parse(widget.promotions.discountedPrice ?? "0") > 0 ? TextDecoration.lineThrough : TextDecoration.none,
                decorationColor: AppTheme.greyText,
                decorationThickness: 1.h,
                color: AppTheme.greyText,
                fontSize: 10.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          SizedBox(width: 5.w),
          Visibility(
            visible: (double.parse(widget.promotions.discountPercent ?? "0")) > 0,
            child: Text(
              "${widget.promotions.discountPercent}% off",
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppTheme.color6AC259,
                fontSize: 10.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      Visibility(
        visible: (double.parse(widget.promotions.cashback ?? '0')) > 0,
        child: Column(
          children: [
            SizedBox(height: 6.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: AppTheme.color3ABE19.withValues(alpha:0.12),
                border: Border.all(color: AppTheme.color6AC259),
              ),
              child: Text(
                "+${widget.promotions.cashback}${(widget.promotions.cashBackType == "value" ? "" : "%")} Cashback",
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.color6AC259,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
      Visibility(
        visible: (double.parse(widget.promotions.finalPrice ?? "0")) > 0,
        child: Column(
          children: [
            SizedBox(height: 8.h),
            Text(
              "Final Price ₹${widget.promotions.finalPrice}",
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppTheme.primaryColor,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
      if (widget.promotions.soldOut ?? false) ...[
        SizedBox(height: 8.h),
        Text(
          "SOLD OUT",
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: AppTheme.colorF95048,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ],
  );
}
