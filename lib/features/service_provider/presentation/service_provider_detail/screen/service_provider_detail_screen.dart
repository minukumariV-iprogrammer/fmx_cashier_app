import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../../core/di/service_locator.dart';
import '../../../../../core/network/api_constants.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/utils/asset_utils.dart';
import '../../../../../core/utils/helper.dart';
import '../../../../../core/utils/toast_utils.dart';
import '../../../../../core/utils/ui_utils.dart';
import '../../../../../core/widgets/custom_network_image.dart';
import '../../../../../core/widgets/image_zoom_interactive.dart';
import '../../../../../core/widgets/launcher.dart';
import '../../../../../core/widgets/screen_wrapper.dart';
import '../../../../home/presentation/widgets/footer_widget.dart';
import '../../../../home/presentation/widgets/need_help_card.dart';
import '../../../../onboarding/presentation/cubit/app_inti_cubit.dart';
import '../../../domain/entities/service_provider_enitity.dart';
import '../../../widgets/call_bottom_sheet.dart';
import '../../../widgets/image_grid.dart';
import '../../../widgets/service_provider_detail_shimmer.dart';
import '../../../widgets/social_media_helper.dart';
import '../bloc/service_provider_detail_bloc.dart';


class ServiceProviderDetailView extends StatelessWidget {
  const ServiceProviderDetailView({super.key});

  @override
  Widget build(BuildContext context)  => MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<ServiceProviderDetailBloc>(),
        ),
        BlocProvider(
          create: (context) => sl<AppIntiCubit>()..getTermsAndConditions("SERVICEPROVIDER"),
        ),
      ],
      child: const ServiceProviderDetailScreen(),
    );
}

class ServiceProviderDetailScreen extends StatefulWidget {
  const ServiceProviderDetailScreen({super.key});

  @override
  State<ServiceProviderDetailScreen> createState() =>
      _ServiceProviderDetailScreenState();
}

class _ServiceProviderDetailScreenState
    extends State<ServiceProviderDetailScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.9);
  Timer? _timer;
  int _currentIndex = 0;
  bool _hasFetchedData = false;

  @override
  void didChangeDependencies() {
    _selectRandomBanner();
    super.didChangeDependencies();
    if(!_hasFetchedData){
      final state = GoRouterState.of(context);
      final data = state.extra as SpList;
      context.read<ServiceProviderDetailBloc>().add(
        FetchUserDataEvent(spList: data),
      );
    }
    _hasFetchedData = true;
  }

  void _startAutoScroll(int bannerCount) {
    _timer?.cancel(); // Cancel existing timer if any

    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (_pageController.hasClients && bannerCount > 0 && mounted) {
        final currentPage = _pageController.page?.round() ?? 0;
        final isLastPage = currentPage == bannerCount - 1;
        final nextPage = isLastPage ? 0 : currentPage + 1;

        if (isLastPage) {
          _pageController.jumpToPage(0);
        } else {
          _pageController.animateToPage(
            nextPage,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        }

        setState(() {
          _currentIndex = nextPage;
        });
      }
    });
  }

  late String _selectedBanner;

  final List<String> _bannerAssetPaths = [
    'assets/images/banner_one.webp',
    'assets/images/banner_four.webp',
    'assets/images/banner_five.webp',
    'assets/images/banner_six.webp',
    'assets/images/banner_seven.webp',
    'assets/images/banner_eight.webp',
    'assets/images/banner_nine.webp',
    'assets/images/banner_ten.webp',
    'assets/images/banner_eleven.webp',
  ];

  void _selectRandomBanner() {
    final random = Random();
    final index = random.nextInt(_bannerAssetPaths.length);
    setState(() {
      _selectedBanner = _bannerAssetPaths[index];
    });
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<ServiceProviderDetailBloc, ServiceProviderDetailState>(
      buildWhen: (previous,current)=> previous.isLoading != current.isLoading || previous.spData != current.spData,
      builder: (context, state) => ScreenWrapper(
          bottomNavigationBar: _buildBottomBar(context, state),
          child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: _buildDetailsUI(state)),
        ),
    );

  Widget _buildDetailsUI(ServiceProviderDetailState state) => (state.isLoading == true)?const ServiceProviderDetailShimmer():Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Image.asset(
              _selectedBanner,
              height: 200.h,
              width: double.infinity,
              fit: BoxFit.cover,
              colorBlendMode: BlendMode.darken,
              errorBuilder: (context, error, stackTrace) => Container(
                  height: 200.h,
                  width: double.infinity,
                  color: Colors.grey,
                ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 16.h, left: 16.w),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => context.pop(),
              ),
            ),
          ],
        ),
        Container(
          transform: Matrix4.translationValues(0.0, -20.h, 0.0),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.r),
                    topRight: Radius.circular(20.r),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 60.h),
                          Divider(height: 40.h,color: Colors.grey.shade100,),
                          Row(
                            children: [
                              Image.asset(
                                AppIcons.locationDot,
                                width: 12.w,
                                height: 16.h,
                              ),
                              SizedBox(width: 6.w),
                              SizedBox(
                                width: 300.w,
                                child: Text(
                                  (state.spData?.preferableWorkAddress?.isNotEmpty == true)
                                      ? state.spData!.preferableWorkAddress!
                                      .map((e) => e[0].toUpperCase() + e.substring(1))
                                      .join(', ')
                                      : '--',
                                  maxLines: 5,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                    color: AppTheme.textBlack,
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    AppIcons.briefCase,
                                    width: 13.w,
                                    height: 12.h,
                                  ),
                                  SizedBox(width: 6.w),
                                  Text(
                                    state.spData?.experience != null
                                        ? "${state.spData!.experience} Years"
                                        : "--",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelMedium?.copyWith(
                                      fontSize: 11.sp,
                                      color: AppTheme.textBlack,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Image.asset(
                                    AppIcons.clock,
                                    width: 13.w,
                                    height: 12.h,
                                  ),
                                  SizedBox(width: 6.w),
                                  Text(
                                    '${state.spData?.openingTime} - ${state.spData?.closingTime}',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelMedium?.copyWith(
                                      fontSize: 11.sp,
                                      color: AppTheme.textBlack,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Image.asset(
                                    AppIcons.moneyBill,
                                    width: 13.w,
                                    height: 12.h,
                                  ),
                                  SizedBox(width: 6.w),
                                  Text(
                                    'Starts from ${Helper.formatIndianCurrency(state.spData?.budget)}',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelMedium?.copyWith(
                                      fontSize: 11.sp,
                                      color: AppTheme.textBlack,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          // _buildJobInfoGrid(context),
                          Divider(height: 40.h,color: Colors.grey.shade100,),
                          _socialMediaHandleWidget(state),
                          SizedBox(height: 10.h),
                          (state.spData?.storeImages?.isNotEmpty == true)
                              ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Photos',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelMedium?.copyWith(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppTheme.color333333,
                                    ),
                                  ),
                                  SizedBox(height: 12.h),
                                  ImageGrid(
                                    imagePaths: state.spData?.storeImages ?? [],
                                  ),
                                  SizedBox(height: 12.h),
                                ],
                              )
                              : const SizedBox.shrink(),
                          (state.spData?.testimonialData.isNotEmpty == true)
                              ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Testimonial',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelMedium?.copyWith(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppTheme.color333333,
                                    ),
                                  ),
                                  SizedBox(height: 12.h),
                                  _carouselWidget(state),
                                ],
                              )
                              : const SizedBox.shrink(),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.r),
                              border: Border.all(
                                color: AppTheme.colorD3D3D3,
                              ),
                              color: AppTheme.color6750A5.withAlpha(20),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.r,
                                vertical: 3.r,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(
                                    AppIcons.verifiedCheck,
                                    width: 12.w,
                                    height: 12.h,
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    'FaydaMX Verified',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelMedium?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 10.sp,
                                      color: AppTheme.color1A1A1A,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            state.spData?.specialization.capitalize() ?? '--',
                            style: Theme.of(
                              context,
                            ).textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            'Contact:',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge?.copyWith(
                              color: AppTheme.textBlack,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 3.h),
                          _buildContactButtons(context, state),
                          SizedBox(height: 20.h),
                          _buildTermsAndConditions(context),
                        ],
                      ),
                    ),
                    const NeedHelpCard(),
                    SizedBox(height: 10.h),
                    const AppFooter(),
                    SizedBox(height: 45.h),// Padding at the bottom
                  ],
                ),
              ),
              Positioned(
                top: -20.h,
                left: 16.w,
                right: 16.w,
                child: _buildJobHeader(context, state),
              ),
            ],
          ),
        ),
      ],
    );

  Widget _buildBottomBar(
    BuildContext context,
    ServiceProviderDetailState state,
  ) => Container(
      //height: 62.h,
      padding: EdgeInsets.fromLTRB(
        22.w,
        10.h,
        22.w,
        10.h + MediaQuery.of(context).viewPadding.bottom,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // GestureDetector(
          //   onTap:
          //       () => SharePlus.instance.share(
          //         ShareParams(text: 'Service Provider Details'),
          //       ),
          //   child: Image.asset(
          //     AppIcons.shareNodes,
          //     color: AppTheme.primaryColor,
          //     width: 20.w,
          //     height: 20.h,
          //   ),
          // ),
          OutlinedButton(
            onPressed: () {
              showCallBottomSheet(context, state.spData?.mobileNumber ?? '','service');
            },
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
              textStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 13.sp,
              ),
            ),
            child: const Text('Contact Now'),
          ),
        ],
      ),
    );

  Widget _buildJobHeader(
    BuildContext context,
    ServiceProviderDetailState state,
  ) => Row(
    children: [
      GestureDetector(
        onTap:
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder:
                    (_) => ImageViewerScreen(
                      imageUrl:
                          '${ApiConstants.s3BucketPathWithoutSlash}${state.spData?.imageUrl ?? ''}',
                    ),
              ),
            ),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppTheme.colorFFAB00),
            shape: BoxShape.circle,
          ),
          child: CustomNetworkImage(
            height: 96.r,
            width: 96.r,
            imageUrl: '${ApiConstants.s3BucketPathWithoutSlash}${state.spData?.imageUrl ?? ''}',
            isCircular: true,
          ),
        ),),
      SizedBox(width: 16.w),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 26.h),
            Row(
              children: [
                Text(
                  state.spData?.name ?? '',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.textPrimaryColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 3.h),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: AppTheme.colorF2F2F2,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.r, vertical: 2.r),
                child: Text(
                  state.spData?.category.name ?? '',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.textBlack,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            SizedBox(height: 3.h),
            Text(
              'ID: ${state.spData?.uniqueId.toString() ?? ''}',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppTheme.color4D4D4D,
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
      InkWell(
        onTap: () {
          _saveContact(
            state.spData?.name ?? '',
            state.spData?.mobileNumber ?? '',
          );
        },
        child: Image.asset(AppIcons.download, height: 16.h, width: 16.w),
      ),
    ],
  );

  Future<void> _saveContact(String name, String phone) async {
    // Validate input first
    if (name.isEmpty && phone.isEmpty) {
      ToastUtils.showErrorToast(message: "Can't save contact without name and phone.");
      return;
    }

    try {
      // Request permission using flutter_contacts (handles both iOS and Android 12+)
      // This automatically requests write permission when needed
      final hasPermission = await FlutterContacts.requestPermission();
      
      if (!hasPermission) {
        // Permission was denied, check the status to provide appropriate feedback
        final permissionStatus = await Permission.contacts.status;
        
        if (permissionStatus.isPermanentlyDenied) {
          // Permission is permanently denied, guide user to settings
          ToastUtils.showErrorToast(
            message: 'Contacts permission is required. Please enable it in Settings.',
          );
          await openAppSettings();
        } else if (permissionStatus.isDenied) {
          // Permission was denied but not permanently
          ToastUtils.showErrorToast(
            message: 'Permission to access contacts was denied.',
          );
        } else {
          // Other states (restricted, etc.)
          ToastUtils.showErrorToast(
            message: 'Unable to access contacts. Please check your settings.',
          );
        }
        return;
      }

      // Permission granted, proceed to save contact
      // Create new contact
      final newContact = Contact()
        ..name.first = name
        ..phones = [Phone(phone)];

      // Insert the contact
      await newContact.insert();
      
      ToastUtils.showErrorToast(message: 'Contact saved successfully!');
    } catch (e) {
      // Handle any errors during permission request or contact insertion
      debugPrint('Error saving contact: $e');
      var errorMessage = 'Error saving contact';
      
      // Provide more specific error messages
      if (e.toString().contains('permission')) {
        errorMessage = 'Permission denied. Please grant contacts permission in Settings.';
      } else if (e.toString().contains('duplicate')) {
        errorMessage = 'Contact already exists.';
      } else {
        errorMessage = 'Error saving contact: ${e.toString()}';
      }
      
      ToastUtils.showErrorToast(message: errorMessage);
    }
  }

  //social media icons
  // call,whatspp,insta,facebook,youtube
  Widget _socialMediaHandleWidget(ServiceProviderDetailState state) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Wrap(
        spacing: 17.w,
        runSpacing: 17.h,
        children: [
          if (state.spData?.mobileNumber.isNotEmpty == true)
            SocialMediaHelper(
              title: 'Call',
              iconPath: AppIcons.phone,
              onTap: () {
                showCallBottomSheet(
                  context,
                  state.spData?.mobileNumber ?? '',
                  'service',
                );
              },
            ),

          if (state.spData?.whatsApp?.isNotEmpty == true)
            SocialMediaHelper(
              title: 'WhatsApp',
              iconPath: AppIcons.whatsApp,
              onTap:
                  () => openWhatsApp(
                    phoneNumber: state.spData?.mobileNumber ?? '',
                  ),
            ),

          if (state.spData?.instagram?.isNotEmpty == true)
            SocialMediaHelper(
              title: 'Instagram',
              iconPath: AppIcons.instagram,
              onTap: () => launchLink(url: state.spData?.instagram),
            ),

          if (state.spData?.facebook?.isNotEmpty == true)
            SocialMediaHelper(
              title: 'Facebook',
              iconPath: AppIcons.facebook,
              onTap: () => launchLink(url: state.spData?.facebook),
            ),

          if (state.spData?.youtube?.isNotEmpty == true)
            SocialMediaHelper(
              title: 'Youtube',
              iconPath: AppIcons.youtube,
              onTap: () => launchLink(url: state.spData?.youtube),
            ),
        ],
      ),
      Divider(height: 40.h, color: Colors.grey.shade100),
    ],
  );

  Widget _buildContactButtons(
    BuildContext context,
    ServiceProviderDetailState state,
  ) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (state.spData?.email?.isNotEmpty == true) ...[
          _contactButton(
            icon: AppIcons.email,
            label: 'Email',
            onPressed: () async {
              final url = Uri(scheme: 'mailto', path: state.spData?.email);
              await Helper().launchUri(url);
            },
            context: context,
          ),
        ],
        SizedBox(width: 8.w),
        if (state.spData?.mobileNumber.isNotEmpty == true) ...[
          _contactButton(
            icon: AppIcons.phone,
            label: 'Call for service',
            onPressed: () {
              showCallBottomSheet(context, state.spData?.mobileNumber ?? '','service');
            },
            context: context,
          ),
        ],
      ],
    );

  Widget _contactButton({
    required BuildContext context,
    required String icon,
    required String label,
    required VoidCallback onPressed,
  }) => InkWell(
      onTap: onPressed,
      child: Chip(
        avatar: Image.asset(icon, width: 16.r, height: 16.r),
        label: Text(label),
        backgroundColor: const Color(0xFFE6EBF6),
        labelStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w500,
          fontSize: 12.sp,
          color: AppTheme.primaryColor,
        ),
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
          side: const BorderSide(color: Colors.transparent),
        ),
      ),
    );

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


  Widget _carouselWidget(ServiceProviderDetailState state) {
    final testimonialDatas = state.spData?.testimonialData ?? [];
    
    // Start auto-scroll if there are testimonials and more than 1 item
    if (testimonialDatas.length > 1) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _startAutoScroll(testimonialDatas.length);
      });
    } else {
      // Stop auto-scroll if there's only 1 or no testimonials
      _timer?.cancel();
    }
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 180.h,
          child: PageView.builder(
            controller: _pageController,
            itemCount: testimonialDatas.length,
            physics: const BouncingScrollPhysics(),
            clipBehavior: Clip.none,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) => AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) {
                  final pageValue = _pageController.page ?? 0.0;
                  final double scale = max(0.85, (1.0 - (pageValue - index).abs() * 0.15));
                  final double opacity = max(0.5, (1.0 - (pageValue - index).abs() * 0.5));
                  return Opacity(
                    opacity: opacity,
                    child: Transform.scale(
                      scale: scale,
                      child: _buildTestimonialCard(testimonialDatas[index]),
                    ),
                  );
                },
              ),
          ),
        ),
        SizedBox(height: 10.h),
        _buildCenteredIndicator(testimonialDatas.length),
      ],
    );
  }

  Widget _buildTestimonialCard(String testimonialText) => Container(
      padding: EdgeInsets.symmetric(horizontal: 12.r, vertical: 12.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20.r,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Center(
        child: Text(
          testimonialText,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: AppTheme.textBlack,
          ),
          maxLines: 6,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  Widget _buildCenteredIndicator(int total) => Container(
      height: 16.h,
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 10.h, top: 8.h),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(total, (index) => index == _currentIndex
                  ? Container(
                    padding: EdgeInsets.only(
                      left: 5.w,
                      right: 5.w,
                      top: 2.h,
                      bottom: 2.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.white,
                      borderRadius: BorderRadius.circular(100),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.black.withAlpha(5),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      "${index + 1}/$total",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppTheme.black,
                        fontSize: 8.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  )
                  : Container(
                    width: 5.w,
                    height: 5.h,
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppTheme.grey,
                    ),
                  )),
          ),
        ],
      ),
    );
  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }
}
