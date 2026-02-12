       import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extension/date_extensions.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/utils/helper.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/widgets/launcher.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../../../onboarding/presentation/cubit/app_inti_cubit.dart';
import '../../../service_provider/widgets/call_bottom_sheet.dart';
import '../../domain/entities/market_ad.dart';
import '../bloc/view_ad/market_place_ads_bloc.dart';
import '../widgets/simmer_market_place_ads_details_screen.dart';

class MarketPlaceDetailScreen extends StatefulWidget {
  final String productAdId;
  const MarketPlaceDetailScreen({required this.productAdId, super.key});

  @override
  State<MarketPlaceDetailScreen> createState() => _MarketPlaceDetailScreenState();
}

class _MarketPlaceDetailScreenState extends State<MarketPlaceDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<MarketPlaceAdsBloc>().add(FetchMarketPlaceDetails(widget.productAdId));
  }

  @override
  Widget build(BuildContext context) => BlocConsumer<MarketPlaceAdsBloc, MarketPlaceAdsState>(
      listener: (context, state) {
        if (state is MarketPlaceAdsDetailsError) {
         ToastUtils.showErrorToast(message: state.message);
         context.pop();
        }
      },
      builder: (context, state) {
        if (state is MarketPlaceAdsLoading) {
          return const SimmerMarketPlaceDetailScreen();
        } else if (state is MarketPlaceAdsDetailsLoaded) {
          return _buildContent(context, state.productAd);
        }
        return const SizedBox();
      },
    );

  Widget _buildContent(BuildContext context, MarkerPlaceAd productAd) => ScreenWrapper(
      bottomNavigationBar: _buildBottomBar(context,productAd),
      backgroundColor: AppTheme.backgroundColor,
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                _imageList(productAd.productImages),
                Padding(
                  padding: EdgeInsets.only(top: 16.h,left: 16.w),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => context.pop(),
                  ),
                ),
              ],
            ),
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
               // color: Theme.of(context).scaffoldBackgroundColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10.h),
                        _buildJobHeader(context,productAd: productAd),
                        Divider(height: 20.h),
                        _buildDetailRow(context, AppIcons.locationDot, productAd.address),
                        SizedBox(height: 10.h),
                        _buildDetailRow(
                            context,
                            AppIcons.moneyBill,
                            productAd.sellingPrice.isNotEmpty
                                ? '₹${double.tryParse(productAd.sellingPrice)?.toStringAsFixed(0) ?? '0'}'
                                : 'Not disclosed'),
                        Divider(height: 20.h),
                        Text(
                          productAd.description,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppTheme.greyText,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Row(
                          children: [
                            Text(
                              'Posted on ',
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppTheme.color4B4958,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                              ),),
                            Text(
                              productAd.adsStartDate.toString().toFormattedDate(),
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppTheme.textBlack,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                              ),),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            Text(
                              'Valid till ',
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppTheme.color4B4958,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                              ),),
                            Text(
                              productAd.adsEndDate.toString().toFormattedDate(),
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppTheme.textBlack,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                              ),),
                          ],
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          'Contact:',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppTheme.textBlack,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        _buildContactButtons(context,productAd: productAd),
                        SizedBox(height: 10.h),
                        _buildTermsAndConditions(context),
                        SizedBox(height: 10.h),
                      ],
                    ),
                  ),
                  const NeedHelpCard(),
                  SizedBox(height: 10.h),
                  const AppFooter(),
                  SizedBox(height: 60.h),
                  // Padding at the bottom
                ],
              ),
            ),
          ],
        ),
      ),
    );


  Widget _imageList(List<String> imageList) {
    final pageController = PageController();
    var currentPage = 0;
    if (imageList.isEmpty) {
      return SizedBox(
        height: 270.h,
        width: double.infinity,
        child: Image.asset(
          'assets/images/no_image.webp',
          fit: BoxFit.cover,
        ),
      );
    }
    return StatefulBuilder(
      builder: (context, setState) => Stack(
        children: [
          SizedBox(
            height: 270.h,
            width: double.infinity,
            child: PageView.builder(
              controller: pageController,
              itemCount: imageList.length,
              onPageChanged: (index) {
                currentPage = index;
                setState(() {});
              },
              itemBuilder: (context, index) => Image.network(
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
                errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) => Image.asset('assets/images/no_image.webp',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned(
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
        ],
      ),
    );
  }

  Widget _buildJobHeader(BuildContext context, {required MarkerPlaceAd productAd}) => Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                productAd.title,
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(
                  color: AppTheme.textBlack,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4.h),
              Container(
                padding: EdgeInsets.only(left: 6.w,right: 6.w,top: 4.h,bottom: 4.h),
                decoration: BoxDecoration(
                  color: AppTheme.black.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  productAd.categoryName,
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium?.copyWith(
                    color: AppTheme.textBlack,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );

  Widget _buildContactButtons(BuildContext context, {required MarkerPlaceAd productAd}) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...[
        _contactButton(
            iconData: Icons.call,
            label: 'Call on alternate number',
            onPressed: () async {
              final url = Uri(scheme: 'tel', path: productAd.phoneNumber);
              await Helper().launchUri(url);
            },
            context: context),
      ],
        ...[
        SizedBox(width: 8.w),
        _contactButton(
            iconAsset: AppIcons.whatsApp,
            label: 'WhatsApp',
            onPressed: () {
              openWhatsApp(phoneNumber: productAd.whatsappNumber ?? '');
            },
            context: context),
      ],
      ],
    );

  Widget _contactButton({
    required BuildContext context,
    required String label,
    required VoidCallback onPressed,
    String? iconAsset,
    IconData? iconData,
  }) {
    assert(iconAsset != null || iconData != null, 'Either iconAsset or iconData must be provided.');
    assert(!(iconAsset != null && iconData != null), 'Cannot provide both iconAsset and iconData. Choose one.');
    return InkWell(
      onTap: onPressed,
      child: Chip(
        avatar: iconData != null // Check if an IconData is provided
            ? Icon(iconData, size: 16.sp) // Use Icon widget
            : Image.asset( // Otherwise, assume it's an asset image
          iconAsset!, // Use the provided asset path
          width: 16.sp, // Set appropriate size
          height: 16.sp,
        ),
        label: Text(label),
        backgroundColor: const Color(0xFFE6EBF6),
        labelStyle: Theme.of(context)
            .textTheme
            .labelMedium
            ?.copyWith(fontWeight: FontWeight.w500, fontSize: 12.sp, color: AppTheme.primaryColor),
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
          side: const BorderSide(color: Colors.transparent),
        ),
      ),
    );
  }

  Widget _buildTermsAndConditions(BuildContext context) => BlocBuilder<AppIntiCubit, AppIntiState>(
    builder: (context, state) {
      if (state is TermAndConditionsLoading) {
        return const Center(child: CircularProgressIndicator());
      } else if (state is TermAndConditionsSuccess){
        return ExpansionTile(
          title: Text(
            'Terms & Condition',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppTheme.textBlack,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          tilePadding: EdgeInsets.zero,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: Html(
                data: state.tnc.description,
                style: {
                  "body": Style(
                      color: AppTheme.greyText,
                      fontSize: FontSize(10.sp),
                      fontWeight: FontWeight.w400,
                      margin: Margins.zero,
                      textAlign: TextAlign.justify,
                      padding: HtmlPaddings.zero,
                      width: Width.auto()
                  ),
                },
              ),
            ),
          ],
        );
      } else {
        return const SizedBox();
      }
    },
  );

  Widget _buildBottomBar(BuildContext context,MarkerPlaceAd productAd) => Container(
      //height: 62.h,
      padding: EdgeInsets.fromLTRB(
          22.w, 10.h, 22.w, 10.h + MediaQuery.of(context).viewPadding.bottom),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ElevatedButton(
            onPressed: () {
              showCallBottomSheet(context, productAd.phoneNumber,'market');
            },
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
              textStyle: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(fontWeight: FontWeight.w500, fontSize: 13.sp),
            ),
            child: const Text('Contact Seller'),
          ),
        ],
      ),
    );


  Widget _buildDetailRow(BuildContext context, String icon, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          icon,
          width: 16.w,
          height: 16.h,
        ),
        SizedBox(width: 8.w),
        Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(
            fontSize: 11.sp,
            color: AppTheme.textBlack,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
}
