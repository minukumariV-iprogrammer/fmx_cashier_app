import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../core/di/service_locator.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/dial_pad_mixin.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../../../home/presentation/widgets/vertical_dash_line_widget.dart';
import '../../domain/entities/promotions_entity.dart';
import '../../domain/entities/store_details_entity.dart';
import '../bloc/deal/deals_bloc.dart';
import '../bloc/deal/deals_event.dart';
import '../bloc/deal/deals_state.dart';
import '../cubit/favorite/favorite_cubit.dart';
import '../widgets/custom_scrolling_view.dart';
import '../widgets/icon_text_item.dart';
import '../widgets/product_card_widget.dart';
import '../widgets/store_brands_spotlight.dart';
import '../widgets/store_product_catlog.dart';
import '../widgets/store_recent_photos.dart';


class StoreDetailPageView extends StatelessWidget {
  final String storeId;
  const StoreDetailPageView({required this.storeId, super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
        providers: [
          BlocProvider<DealBloc>(create: (_) => sl<DealBloc>()..add(FetchStoreDetails(storeId))),
          BlocProvider<FavoriteCubit>(create: (_) => sl<FavoriteCubit>()),
      ],
      child: const StoreDetailPage(),

    );
}

class StoreDetailPage extends StatelessWidget {
  const StoreDetailPage({super.key});

  @override
  Widget build(BuildContext context) => ScreenWrapper(
     bottomNavigationBar:  _ActionButtons(context),
      child: BlocConsumer<DealBloc, DealState>(
        listener: (context, state) {
          if (state is DealStoreError) {
            ToastUtils.showErrorToast(message: state.message);
            if(context.mounted){
              context.pop();
            }
          }
        },
        builder: (context, state) {
          if (state is DealLoadingState || state is DealInitialState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is StoreDetailsLoadedState) {
            return StoreDetailsContentView(storeDetails: state.storeDetails);
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
}


class _ActionButtons extends StatefulWidget {
  final BuildContext context;
  const _ActionButtons(this.context);

  @override
  State<_ActionButtons> createState() => _ActionButtonsState();
}

class _ActionButtonsState extends State<_ActionButtons> {

  @override
  Widget build(BuildContext context) => Padding(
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
              ],
            ),
            InkWell(
              onTap: () {
                context.push(AppRoutes.rewardAndCalculator);
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.r),
                  color: AppTheme.white,
                  border: Border.all(color: AppTheme.primaryColor),
                ),
                child: Text(
                  "Calculate Reward",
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
class StoreDetailsContentView extends StatelessWidget {
  final StoreDetailsEntity storeDetails;

  const StoreDetailsContentView({required this.storeDetails, super.key});

  @override
  Widget build(BuildContext context) =>SingleChildScrollView(
    physics: const ClampingScrollPhysics(),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            SizedBox(
              height: 220.h,
              width: double.infinity,
              child: _storeImage(),
            ),
            _buildTopIcons(context),
            Positioned(
              top: 220.h - 16.h,
              left: 0,
              right: 0,
              child: Container(
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppTheme.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    topRight: Radius.circular(16.r),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 220.h - 55.h,
              right: 20.w,
              child: _buildLocationIcon(),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _storeDetailContainer(context),
              SizedBox(height: 10.h),
              RecentPhotosWidget(imageUrls: storeDetails.recentPhotos),
              SizedBox(height: 10.h),
              StoreBrandSpotlightWidget(brands: storeDetails.brands),
              SizedBox(height: 10.h),
              StoreProductCatalogWidget(
                productCatalogList: storeDetails.productCatalogList,
              ),
              SizedBox(height: 10.h),
              _productList(context, storeDetails.promotions),
              SizedBox(height: 10.h),
              const DashedLine(
                length: double.infinity,
                color: Color(0xFFE0E1E5),
                dashLength: 2,
                dashSpace: 2,
                direction: Axis.horizontal,
              ),
              _aboutWidget(context),
              _InfoSections(
                termsAndConditions: storeDetails.termsAndConditions,),
              const NeedHelpCard(),
              SizedBox(height: 10.h),
              const AppFooter(),
            ],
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
          Container(
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.4), // Semi-transparent background
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: Icon(
                Icons.arrow_back, // 2. Using a standard Material Icon
                color: Colors.white,
                size: 22.h,
              ),
              // Remove default padding to fit the circle perfectly
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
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
    Widget _buildLocationIcon() => SizedBox(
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
            //  borderRadius: BorderRadiusGeometry.circular(50.r),
              child: Image.network(
                height: 64.h,
                width: 64.h,
                "${ApiConstants.s3BucketPathWithoutSlash}${storeDetails.storeLogo}",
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
    );

  Future<void> _launchURL(String _url) async {
   if(_url.isEmpty) {
     ToastUtils.showErrorToast(message: "Website not found");
   };
   if(!_url.startsWith('http')) {
     _url = 'http://$_url';
   }

    final Uri uri = Uri.parse(_url);

    // Attempt to launch
    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      ToastUtils.showErrorToast(message: "Website not found");
    }
  }

    Widget _productList(BuildContext context, List<PromotionsEntity> promotionsList) {
      if(promotionsList.isEmpty){
        return const SizedBox.shrink();
      }else{
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  'Active Deals (${promotionsList.length})',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.color333333,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 173.w,
                  mainAxisExtent: 346.h,
                  crossAxisSpacing: 12.w,
                  mainAxisSpacing: 12.h,
                ),
                itemCount: promotionsList.length,
                itemBuilder:
                    (context, index) =>
                    ProductCardWidget(promotions: promotionsList[index]),
              ),
            ],
          ),
        );
      }
    }

    Widget _storeImage() {
      if (storeDetails.storeImages.isEmpty) {
        return Container(
          height: 231.h,
          color: Colors.grey[300],
          child: const Center(child: Icon(Icons.image_not_supported)),
        );
      }

    final int defaultPhotoIndex = storeDetails.defaultImage ?? 0;
    final PageController pageController = PageController(
      initialPage: defaultPhotoIndex,
    );

      return Container(
        decoration: const BoxDecoration(color: Colors.grey),
        height: 231.h,
        child: PageView.builder(
          controller: pageController,
          itemCount: storeDetails.storeImages.length,
          itemBuilder: (context, index) {
            final imageUrl = ApiConstants.s3BucketPathWithoutSlash + storeDetails.storeImages[index];
            return CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              width: double.infinity,
              placeholder: (context, url) => Container(
                height: 231.h,
                color: Colors.grey[300],
                child: const Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (context, url, error) => Container(
                height: 231.h,
                color: Colors.grey[300],
                child: const Icon(Icons.error),
              ),
            );
          },
        ),
      );
    }

    Widget _storeDetailContainer(BuildContext context) => Container(
      color: AppTheme.white,
      padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 0.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            storeDetails.name.capitalize(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppTheme.textPrimaryColor,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 5.h),
          SizedBox(
            height: 30.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.zero,
              itemCount: storeDetails.categories.length,
              itemBuilder: (context, index) {
                final item = storeDetails.categories[index];
                return Container(
                  margin: EdgeInsets.only(right: 4.w),
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 8.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100.r),
                    color: AppTheme.colorF2F2F2,
                  ),
                  child: Text(
                    item.capitalize(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.color1A1A1A,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 12.h),
          Divider(color: AppTheme.colorCBCED1.withValues(alpha:0.2), thickness: 1.h),
          SizedBox(height: 10.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('assets/images/store_location.webp', height: 20.h, width: 15.w, errorBuilder: (c, o, s) => Icon(Icons.location_on, size: 20.sp)),
              SizedBox(width: 6.w),
              Flexible(
                child: Text(
                  storeDetails.address.capitalize(),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textPrimaryColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Image.asset('assets/images/clock_icon.webp', height: 20.h, width: 15.w, color: AppTheme.colorFF30B0C7, errorBuilder: (c, o, s) => Icon(Icons.access_time, size: 20.sp, color: AppTheme.colorFF30B0C7)),
              SizedBox(width: 6.w),
              Text(
                storeDetails.isOpen ? "Open" : "Closed",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: storeDetails.isOpen ? AppTheme.color407BFF : Colors.red,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                height: 5.h,
                width: 5.w,
                decoration: const BoxDecoration(
                  color: Color(0xFF4B4958),
                  shape: BoxShape.circle,
                ),
                margin: EdgeInsets.symmetric(horizontal: 6.w),
              ),
              Text(
                "Closes ${storeDetails.closingTime}",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textPrimaryColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                height: 5.h,
                width: 5.w,
                decoration: const BoxDecoration(
                  color: AppTheme.greyText,
                  shape: BoxShape.circle,
                ),
                margin: EdgeInsets.symmetric(horizontal: 6.w),
              ),
              Expanded(
                child: Text(
                  storeDetails.operatingHours,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.greyText,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          if (storeDetails.isEmiAvailable)Column(
            children: [
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 3.h),
                    child: Image.asset('assets/images/emi_icon.webp', height: 12.h, width: 12.w, errorBuilder: (c, o, s) => Icon(Icons.credit_card, size: 12.sp)),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    "EMI Available",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.color1A1A1A,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
            ],
          ),
          Divider(color: AppTheme.colorCBCED1.withValues(alpha:0.2), thickness: 1.h),
          SizedBox(height: 12.h),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
            width: double.infinity,
            height: 40.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.orange.shade100,
                  Colors.red.shade100,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(30.0),
            ),
            child: CustomScrollingView(
              children: storeDetails.offer.map((offerText) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: IconTextItem(
                    text: offerText.capitalize(),
                    textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.color1A1A1A,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )).toList(),
            ),
          ),

          SizedBox(height: 12.h),
          Divider(color: AppTheme.colorCBCED1.withValues(alpha:0.2), thickness: 1.h),
          SizedBox(height: 16.h),
          SocialActionsRow(
              phoneNumber: storeDetails.phoneNumber,
              whatsappNumber: storeDetails.socialMedia.whatsApp,
              destinationQuery: storeDetails.socialMedia.direction,
              facebookPageIdentifier: storeDetails.socialMedia.facebook,
              instagramUsername: storeDetails.socialMedia.instagram),
          SizedBox(height: 16.h),
          Divider(color: AppTheme.colorCBCED1.withValues(alpha:0.2), thickness: 1.h),
        ],
      ),
    );

    Widget _aboutWidget(BuildContext context) => Container(
      color: AppTheme.colorF2EEF1,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10.h),
          Text(
            "About",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppTheme.textPrimaryColor,
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 3.h),
          Text(
            storeDetails.about.capitalize(),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.color4B4958,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 20.h),
          _contactWidget(context),
          Visibility(
            visible: storeDetails.paymentMethods.isNotEmpty,
            child: Column(
              children: [
                SizedBox(height: 20.h),
                _paymentMethodsWidget(context),
              ],
            ),
          ),
          Visibility(
            visible: storeDetails.financeMethods.isNotEmpty,
            child: Column(
              children: [
                SizedBox(height: 20.h),
                _financerMethodsWidget(context),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          _storeIDWidget(context),
          SizedBox(height: 20.h),
          _gstNumberWidget(context),
          SizedBox(height: 20.h),
        ],
      ),
    );

    Widget _contactWidget(BuildContext context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Contact",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppTheme.color333333,
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 5.h),
        Wrap(
          spacing: 12.0,
          runSpacing: 8.0,
          children: [
            if (storeDetails.email != null)
              InkWell(
                onTap: () async {
                  final url = Uri(
                    scheme: 'mailto',
                    path: storeDetails.email,
                  );
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url);
                  }
                },
                child: _contactChip(context, 'assets/images/email.webp', 'Email', icon: Icons.email),
              ),

            if (storeDetails.contactDetails != null)
              ...storeDetails.contactDetails!.map((contact) => InkWell(
                onTap: () async {
                  final Uri url = Uri(scheme: 'tel', path: contact.phoneNumber);
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Could not call ${contact.phoneNumber}')),
                    );
                  }
                },
                child: _contactChip(
                  context,
                  'assets/images/customer_care.webp', // Generic image asset
                  contact.type ?? "",
                  icon: Icons.call,
                ),
              )).toList(),

            if(storeDetails.websiteLink != null && storeDetails.websiteLink!.isNotEmpty)
              InkWell(
                onTap: () {
                  _launchURL(storeDetails.websiteLink);
                },
                child: _contactChip(context, 'assets/images/website.webp', 'Website', icon: Icons.web),)
          ],
        )
      ],
    );

  Widget _contactChip(BuildContext context, String imagePath, String label, {required IconData icon}) => Container(
    margin: EdgeInsets.only(right: 6.w),
    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
    decoration: BoxDecoration(
        color: AppTheme.colorFFE6EBF6,
        borderRadius: BorderRadius.circular(100.r)),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(imagePath, height: 12.h, width: 12.w, errorBuilder: (c, o, s) => Icon(icon, size: 12.sp, color: AppTheme.primaryColor)),
        SizedBox(width: 7.w),
        Text(label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: AppTheme.primaryColor,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );

    Widget _paymentMethodsWidget(BuildContext context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Payment Mode",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppTheme.color333333,
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 5.h),
        Wrap(
          spacing: 6.0.w,
          runSpacing: 6.0.h,
          children: storeDetails.paymentMethods.map((method) => Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
                color: AppTheme.colorE5E5E5,
                borderRadius: BorderRadius.circular(100.r)),
            child: Text(
              method,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppTheme.color1A1A1A,
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          )).toList(),
        ),
      ],
    );

    Widget _financerMethodsWidget(BuildContext context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Easy Finance Available from",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppTheme.color333333,
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 5.h),
        Wrap(
          spacing: 6.0.w,
          runSpacing: 6.0.h,
          children: storeDetails.financeMethods.map((method) => ClipRRect(
           // borderRadius: BorderRadiusGeometry.circular(100.r),
            child: CachedNetworkImage(
              imageUrl: ApiConstants.s3BucketPathWithoutSlash+method.financeLogo,
              fit: BoxFit.cover,
              width: 24.w,
              height: 24.h,
              placeholder: (context, url) => Container(
                width: 24.w,
                height: 24.h,
                color: Colors.grey[300],
                child: const Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (context, url, error) => Container(
                width: 24.w,
                height: 24.h,
                color: Colors.grey[300],
                child: const Icon(Icons.error),
              ),
            ),
          )).toList(),
        ),
      ],
    );

    Widget _storeIDWidget(BuildContext context) => Row(
      children: [
        Text(
          "Store ID: ",
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppTheme.color4B4958,
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          storeDetails.storeDisplayId,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppTheme.black,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );

    Widget _gstNumberWidget(BuildContext context) => Row(
      children: [
        Text(
          "GST: ",
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppTheme.color4B4958,
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          storeDetails.gstNumber,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppTheme.black,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
Widget baseContainerWidget(BuildContext context, String imagePath, String title, {required IconData icon}) => Column(
  children: [
    Container(
      height: 50.h,
      width: 50.w,
      decoration: const BoxDecoration(
          color: Color(0xFFFFF4E6), shape: BoxShape.circle),
      child: Center(
        child: SizedBox(
            height: 16.h,
            width: 16.w,
            child: Image.asset(imagePath,
                height: 16.h,
                width: 16.w,
                errorBuilder: (c, o, s) => Icon(icon, size: 24.sp, color: Colors.orange[800]))),
      ),
    ),
    SizedBox(height: 4.h),
    Text(
      title,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: AppTheme.color1C1C1B,
        fontSize: 10.sp,
        fontWeight: FontWeight.w600,
      ),
    ),
  ],
);

class SocialActionsRow extends StatelessWidget with DialPadLauncher {
  final String? phoneNumber;
  final String? whatsappNumber;
  final String? destinationQuery;
  final String? instagramUsername;
  final String? facebookPageIdentifier;

  const SocialActionsRow({
    super.key,
    this.phoneNumber,
    this.whatsappNumber,
    this.destinationQuery,
    this.instagramUsername,
    this.facebookPageIdentifier,
  });

  @override
  Widget build(BuildContext context) {
    final List<Widget> actionWidgets = [];
    
    if (phoneNumber != null && phoneNumber!.isNotEmpty) {
      actionWidgets.add(
        InkWell(
          onTap: () async {
            try {
              await openDialPad(phoneNumber!);
            } catch (e) {
              ToastUtils.showErrorToast(message: "Error opening dial pad");
            }
          },
          child: baseContainerWidget(context, "assets/images/phone_icon.webp", "Call", icon: Icons.phone),
        ),
      );
    }
    
    if (whatsappNumber != null && whatsappNumber!.isNotEmpty) {
      actionWidgets.add(
        InkWell(
          onTap: () async {
            try {
              await openWhatsAppChat(whatsappNumber!);
            } catch (e) {
              ToastUtils.showErrorToast(message: "WhatsApp not found");
            }
          },
          child: baseContainerWidget(context, "assets/images/whats_app_icon.webp", "WhatsApp", icon: Icons.chat_bubble),
        ),
      );
    }
    
    if (destinationQuery != null && destinationQuery!.isNotEmpty) {
      actionWidgets.add(
        InkWell(
          onTap: () async {
            try {
              await openGoogleMapsDirections(destinationQuery!);
            } catch (e) {
              ToastUtils.showErrorToast(message: "Map not found");
            }
          },
          child: baseContainerWidget(context, "assets/images/direction_icon.webp", "Direction", icon: Icons.directions),
        ),
      );
    }
    
    if (instagramUsername != null && instagramUsername!.isNotEmpty) {
      actionWidgets.add(
        InkWell(
          onTap: () async {
            try {
              await openInstagramProfile(instagramUsername!);
            } catch (e) {
              ToastUtils.showErrorToast(message: "Instagram not found");
            }
          },
          child: baseContainerWidget(context, "assets/images/instagram_icon.webp", "Instagram", icon: Icons.camera_alt),
        ),
      );
    }
    
    if (facebookPageIdentifier != null && facebookPageIdentifier!.isNotEmpty) {
      actionWidgets.add(
        InkWell(
          onTap: () async {
            try {
              await openFacebookPage(facebookPageIdentifier!);
            } catch (e) {
              ToastUtils.showErrorToast(message: "Facebook not found");
            }
          },
          child: baseContainerWidget(context, "assets/images/facbook_icon.webp", "Facebook", icon: Icons.facebook),
        ),
      );
    }
    
    final List<Widget> children = [];
    for (int i = 0; i < actionWidgets.length; i++) {
      children.add(actionWidgets[i]);
      if (i < actionWidgets.length - 1) {
        children.add(SizedBox(width: 12.w));
      }
    }
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }
}
class _InfoSections extends StatelessWidget {
  final StoreSectionEntity termsAndConditions;
  const _InfoSections({required this.termsAndConditions});

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
    child: Theme(
      data: Theme.of(context).copyWith(
        dividerColor: Colors.transparent, // removes divider line
        splashColor: Colors.transparent,  // removes ripple
        highlightColor: Colors.transparent, // removes tap highlight
        hoverColor: Colors.transparent,
      ),
      child: ExpansionTile(
        title: Text(
          termsAndConditions.title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppTheme.textBlack,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        tilePadding: EdgeInsets.zero,
        children: <Widget>[
          Html(
            data: termsAndConditions.content,
            style: {
              "body": Style(
                  color: AppTheme.textBlack,
                  fontSize: FontSize(10.sp),
                  fontWeight: FontWeight.w400,
                  margin: Margins.zero,
                  textAlign: TextAlign.justify,
                  padding: HtmlPaddings.zero,
                  width: Width.auto()
              ),
            },
          ),
        ],
      ),
    ),
  );
}
