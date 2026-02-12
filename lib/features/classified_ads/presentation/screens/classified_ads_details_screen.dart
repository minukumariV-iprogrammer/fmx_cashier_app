import 'dart:math';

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
import '../../../../core/widgets/launcher.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../../../onboarding/presentation/cubit/app_inti_cubit.dart';
import '../../../service_provider/widgets/call_bottom_sheet.dart';
import '../../domain/entities/job_ad.dart';
import '../bloc/view_ad/classified_ads_bloc.dart';
import '../widgets/simmer_classified_ads_details_screen.dart';

class ClassifiedAddDetailScreen extends StatefulWidget {
  final String jobAdId;
  const ClassifiedAddDetailScreen({required this.jobAdId, super.key});

  @override
  State<ClassifiedAddDetailScreen> createState() => _ClassifiedAddDetailScreenState();
}

class _ClassifiedAddDetailScreenState extends State<ClassifiedAddDetailScreen> {
  @override
  void initState() {
    super.initState();
    _selectRandomBanner();
    context.read<ClassifiedAdsBloc>().add(FetchJobAdDetails(widget.jobAdId));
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
  Widget build(BuildContext context) => BlocBuilder<ClassifiedAdsBloc, ClassifiedAdsState>(
      builder: (context, state) {
        if (state is ClassifiedAdsLoading) {
          return const SimmerClassifiedAddDetailScreen();
        } else if (state is ClassifiedAdsDetailsLoaded) {
          return _buildContent(context, state.jobAd);
        } else if (state is ClassifiedAdsDetailsError) {
          return const Scaffold(
            body: Center(child: Text("Something went wrong.")),
          );
        }
        return const Scaffold(
          body: Center(child: Text("Something went wrong.")),
        );
      },
    );

  // Your existing detail screen widget, now takes a JobAd object
  Widget _buildContent(BuildContext context, JobAd jobAd) => ScreenWrapper(
      backgroundColor: AppTheme.backgroundColor,
      bottomNavigationBar: _buildBottomBar(context,jobAd.phoneNumber),
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  _selectedBanner,
                  height: 200.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  color: Colors.black.withValues(alpha:0.4),
                  colorBlendMode: BlendMode.darken,
                  errorBuilder: (context, error, stackTrace) => Container(
                      height: 200.h,
                      width: double.infinity,
                      color: Colors.grey,
                    ),
                ),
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
            transform: Matrix4.translationValues(0.0, -20.h, 0.0),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20.r),
                        topRight: Radius.circular(20.r),
                      )),
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 40.h),
                        Divider(height: 30.h),
                        _buildJobInfoGrid(context, jobAd: jobAd),
                        Divider(height: 40.h),
                        Text(
                          jobAd.description,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppTheme.greyText,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 24.h),

                        Row(
                          children: [
                            Text(
                              'Posted on ',
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppTheme.textBlack,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),),
                            Text(
                              jobAd.postedDate.toString().toFormattedDate(),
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
                                color: AppTheme.textBlack,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),),

                            Text(
                              jobAd.validTillDate.toString().toFormattedDate(),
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
                        _buildContactButtons(context, jobAd: jobAd),
                        SizedBox(height: 10.h),
                        _buildTermsAndConditions(context),
                        SizedBox(height: 10.h),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: -30.h,
                  left: 16.w,
                  right: 16.w,
                  child: _buildJobHeader(context, jobAd: jobAd),
                ),
              ],
            ),
          ),
          const NeedHelpCard(),
          SizedBox(height: 10.h),
          const AppFooter(),
          SizedBox(height: 80.h),
        ],
      ),
    ),
  );

  Widget _buildJobHeader(BuildContext context, {required JobAd jobAd}) => Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        ClipOval(
          child: Image.network(
            ApiConstants.s3BucketPathWithoutSlash+jobAd.companyLogoUrl,
            fit: BoxFit.cover,
            height: 80.r,
            width: 80.r,
            color: Colors.black.withValues(alpha:0.4),
            colorBlendMode: BlendMode.darken,
            errorBuilder: (context, error, stackTrace) => Container(
                height: 80.r,
                width: 80.r,
                decoration: const BoxDecoration(
                  color: Colors.orange,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.delivery_dining, color: Colors.white, size: 60.r),
              ),
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(jobAd.title,
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(
                  color: AppTheme.textBlack,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4.h),
              Text(jobAd.companyName,
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(
                  color: AppTheme.textBlack,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),)
            ],
          ),
        ),
      ],
    );

  Widget _buildContactButtons(BuildContext context, {required JobAd jobAd}) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (jobAd.email != null && jobAd.email!.isNotEmpty)
          _contactButton(
              iconData: Icons.email,
              label: 'Email',
              onPressed: () async {
                final url = Uri(scheme: 'mailto', path: jobAd.email);
                await Helper().launchUri(url);
              },
              context: context),
        if (jobAd.phoneNumber != null && jobAd.phoneNumber!.isNotEmpty) ...[
          SizedBox(width: 8.w),
          _contactButton(
              iconData: Icons.call,
              label: 'Call for service',
              onPressed: () async {
                final url = Uri(scheme: 'tel', path: jobAd.phoneNumber);
                await Helper().launchUri(url);
              },
              context: context),
        ],
        if (jobAd.whatsappNumber != null && jobAd.whatsappNumber!.isNotEmpty) ...[
          SizedBox(width: 8.w),
          _contactButton(
              iconAsset: AppIcons.whatsApp,
              label: 'WhatsApp',
              onPressed: () {
                openWhatsApp(phoneNumber: jobAd.whatsappNumber ?? '');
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
        avatar: iconData != null
            ? Icon(iconData, size: 16.sp)
            : Image.asset(
          iconAsset!,
          width: 16.sp,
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
              padding: const EdgeInsets.only(right: 8.0),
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

  Widget _buildBottomBar(BuildContext context, String? phoneNumber) => Container(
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
          // Image.asset(
          //   AppIcons.shareNodes,
          //   color: AppTheme.primaryColor,
          //   width: 20.w,
          //   height: 20.h,
          // ),
          ElevatedButton(
            onPressed: () {
              showCallBottomSheet(context, phoneNumber ?? "","classified");
            },
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
              textStyle: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(fontWeight: FontWeight.w500, fontSize: 13.sp),
            ),
            child: const Text('Contact Now'),
          ),
        ],
      ),
    );

  Widget _buildJobInfoGrid(BuildContext context, {required JobAd jobAd}) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(context, AppIcons.locationDot, jobAd.location),
        SizedBox(height: 12.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildDetailRow(
                context, AppIcons.briefCase,"${jobAd.experience}yr"), // Example, could be another property
            _buildDetailRow(context, AppIcons.clock, jobAd.employmentType),
            _buildDetailRow(
                context,
                AppIcons.moneyBill,
                jobAd.salary != null
                    ? '₹${jobAd.salary?.toStringAsFixed(0)}/m'
                    : 'Not disclosed'),
          ],
        ),
      ],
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
