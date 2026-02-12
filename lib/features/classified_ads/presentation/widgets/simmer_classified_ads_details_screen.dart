import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';


/*class SimmerClassifiedAddDetailScreen extends StatelessWidget {
  final JobAd jobAd;
  const SimmerClassifiedAddDetailScreen({super.key, required this.jobAd});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _buildBottomBar(context),
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            expandedHeight: 200.h,
            pinned: true,
            stretch: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => context.pop()
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                jobAd.companyLogoUrl,
                fit: BoxFit.cover,
                color: Colors.black.withValues(alpha:0.4),
                colorBlendMode: BlendMode.darken,
                errorBuilder: (context, error, stackTrace) {
                  return Container(color: Colors.grey);
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    //color: Colors.amber,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.r),
                      topRight: Radius.circular(20.r),
                    ),
                  ),
                  width: double.infinity,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //Divider(height: 80.h),
                        SizedBox(height: 60.h),
                        _buildJobInfoGrid(context),
                        Divider(height: 40.h),
                        Text(
                          jobAd.description,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        Text(
                            'Posted on ${DateFormat.yMMMMd().format(jobAd.postedDate)}',
                            style: Theme.of(context).textTheme.bodySmall
                        ),
                        SizedBox(height: 4.h),
                        Text(
                            'Valid till ${DateFormat.yMMMMd().format(jobAd.validTillDate)}',
                            style: Theme.of(context).textTheme.bodySmall
                        ),
                        SizedBox(height: 24.h),
                        Text(
                          'Contact:',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        SizedBox(height: 16.h),
                        _buildContactButtons(context),
                        SizedBox(height: 24.h),
                        _buildTermsAndConditions(context),
                        SizedBox(height: 24.h), // Padding at the bottom
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: -40.h,
                  left: 16.w,
                  right: 16.w,
                  child: _buildJobHeader(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJobHeader(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          height: 80.r,
          width: 80.r,
          decoration: BoxDecoration(
            color: Colors.orange,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.delivery_dining, color: Colors.white, size: 60.r),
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
  }
  Widget _buildContactButtons(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (jobAd.email != null) _contactButton(icon: Icons.email, label: 'Email', onPressed: () {},context: context),
        if (jobAd.phoneNumber != null) ...[
          SizedBox(width: 8.w),
          _contactButton(icon: Icons.call, label: 'Call', onPressed: () {},context: context),
        ],
        if (jobAd.whatsappNumber != null) ...[
          SizedBox(width: 8.w),
          _contactButton(icon: Icons.chat_bubble, label: 'WhatsApp', onPressed: () {},context: context),
        ],
      ],
    );
  }
  Widget _contactButton({required BuildContext context, required IconData icon, required String label, required VoidCallback onPressed}) {
    return InkWell(
      onTap: onPressed,
      child: Chip(
        avatar: Icon(icon, size: 16.sp),
        label: Text(label),
        backgroundColor: const Color(0xFFE6EBF6),
        labelStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: 12.sp
        ),
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
          side: const BorderSide(color: Colors.transparent),
        ),
      ),
    );
  }
  Widget _buildTermsAndConditions(BuildContext context) {
    return ExpansionTile(
      title: Text('Terms & Condition',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      tilePadding: EdgeInsets.zero,
      children: <Widget>[
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Text(
            'Here are the terms and conditions for the job. This section will contain all the legal and contractual details that the applicant needs to be aware of before applying.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
  Widget _buildBottomBar(BuildContext context) {
    return Container(
      //height: 62.h,
      padding: EdgeInsets.fromLTRB(22.w, 10.h, 22.w, 10.h + MediaQuery.of(context).viewPadding.bottom),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: Colors.grey.shade300, width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            AppIcons.shareNodes,
            color: AppTheme.primaryColor,
            width: 20.w,
            height: 20.h,
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
              textStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 13.sp
              ),
            ),
            child: const Text('Contact Now'),
          ),
        ],
      ),
    );
  }
  Widget _buildJobInfoGrid(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(context, AppIcons.locationDot, jobAd.location),
        SizedBox(height: 12.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildDetailRow(context, AppIcons.briefCase, '---'), // Example, could be another property
            _buildDetailRow(context, AppIcons.clock,  jobAd.employmentType),
            _buildDetailRow(context, AppIcons.moneyBill,jobAd.salary != null ? '₹${jobAd.salary?.toStringAsFixed(0)}/m' : 'Not disclosed'),
          ],
        ),
      ],
    );
  }
  Widget _buildDetailRow(BuildContext context, String icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          icon,
          width: 16.w,
          height: 16.h,
        ),
        SizedBox(width: 8.w),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context,).textTheme.labelMedium?.copyWith(
              fontSize: 11.sp,
              color: AppTheme.textBlack,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}*/


class SimmerClassifiedAddDetailScreen extends StatelessWidget {
  const SimmerClassifiedAddDetailScreen({super.key});

  @override
  Widget build(BuildContext context) => ScreenWrapper(
      bottomNavigationBar: _buildBottomBar(context),
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                  "",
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
                              SizedBox(height: 40.h),
                              Divider(height: 40.h),
                              _buildJobInfoGrid(context),
                              Divider(height: 40.h),
                              AppShimmerView(
                                child: Text(
                                  "Text Sample Text Sample Text Sample Text Sample Text Sample Text Sample Text Sample Text Sample Text Sample Text Sample Text Sample Text Sample Text Sample Text Sample",
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: AppTheme.greyText,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              SizedBox(height: 24.h),
                              AppShimmerView(
                                child: Text(
                                    'Posted on 29-19-1994")}',
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: AppTheme.textBlack,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                  ),),
                              ),
                              SizedBox(height: 4.h),
                              AppShimmerView(
                                child: Text(
                                    'Valid till 29-19-1994}',
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: AppTheme.textBlack,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                  ),),
                              ),
                              SizedBox(height: 10.h),
                              AppShimmerView(
                                child: Text(
                                  'Contact:',
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: AppTheme.textBlack,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              SizedBox(height: 4.h),
                              _buildContactButtons(context),
                              SizedBox(height: 10.h),
                              _buildTermsAndConditions(context),
                              SizedBox(height: 10.h),
                            ],
                          ),
                        ),
                        const NeedHelpCard(),
                        SizedBox(height: 10.h),
                        const AppFooter(),// Padding at the bottom
                      ],
                    ),
                  ),
                  Positioned(
                    top: -30.h,
                    left: 16.w,
                    right: 16.w,
                    child: _buildJobHeader(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

  Widget _buildJobHeader(BuildContext context) => Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        AppShimmerView(
          child: Container(
            height: 80.r,
            width: 80.r,
            decoration: const BoxDecoration(
              color: Colors.orange,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.delivery_dining, color: Colors.white, size: 60.r),
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppShimmerView(
                child: Text(
                  "Text Sample",
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium?.copyWith(
                    color: AppTheme.textBlack,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              AppShimmerView(
                child: Text(
                  "Text Sample",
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

  Widget _buildContactButtons(BuildContext context) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          _contactButton(
              icon: Icons.email,
              label: 'Email',
              onPressed: () {},
              context: context),
          SizedBox(width: 8.w),
          _contactButton(
              icon: Icons.call,
              label: 'Call for service',
              onPressed: () {},
              context: context),
          SizedBox(width: 8.w),
          _contactButton(
              icon: Icons.chat,
              label: 'WhatsApp',
              onPressed: () {},
              context: context),
        ],
    );

  Widget _contactButton(
      {required BuildContext context,
        required IconData icon,
        required String label,
        required VoidCallback onPressed}) => InkWell(
      onTap: onPressed,
      child: AppShimmerView(
        child: Chip(
          avatar: Icon(icon, size: 16.sp),
          label: Text(label),
          backgroundColor: const Color(0xFFE6EBF6),
          labelStyle: Theme.of(context)
              .textTheme
              .labelMedium
              ?.copyWith(fontWeight: FontWeight.w500, fontSize: 12.sp,color: AppTheme.primaryColor),
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
            side: const BorderSide(color: Colors.transparent),
          ),
        ),
      ),
    );

  Widget _buildTermsAndConditions(BuildContext context) => ExpansionTile(
      initiallyExpanded: true,
      title: Container(
        color: Colors.white,
        child: AppShimmerView(
          child: Text(
            'Terms & Condition',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppTheme.textBlack,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
      tilePadding: EdgeInsets.zero,
      children: <Widget>[
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: AppShimmerView(
            child: Text(
              'Here are the terms and conditions for the job. This section will contain all the legal and contractual details that the applicant needs to be aware of before applying.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppTheme.greyText,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ],
    );

  Widget _buildBottomBar(BuildContext context) => Container(
      //height: 62.h,
      padding: EdgeInsets.fromLTRB(
          22.w, 10.h, 22.w, 10.h + MediaQuery.of(context).viewPadding.bottom),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppShimmerView(
            child: Image.asset(
              AppIcons.shareNodes,
              color: AppTheme.primaryColor,
              width: 20.w,
              height: 20.h,
            ),
          ),
          AppShimmerView(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
                textStyle: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(fontWeight: FontWeight.w500, fontSize: 13.sp),
              ),
              child: const Text('Contact Now'),
            ),
          ),
        ],
      ),
    );

  Widget _buildJobInfoGrid(BuildContext context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(context, AppIcons.locationDot, "Text Sample"),
        SizedBox(height: 12.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildDetailRow(
                context, AppIcons.briefCase, '---'), // Example, could be another property
            _buildDetailRow(context, AppIcons.clock, "Text Sample"),
            _buildDetailRow(
                context,
                AppIcons.moneyBill,
                    'Not disclosed'),
          ],
        ),
      ],
    );

  Widget _buildDetailRow(BuildContext context, String icon, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppShimmerView(
          child: Image.asset(
            icon,
            width: 16.w,
            height: 16.h,
          ),
        ),
        SizedBox(width: 8.w),
        AppShimmerView(
          child: Text(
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
        ),
      ],
    );
}