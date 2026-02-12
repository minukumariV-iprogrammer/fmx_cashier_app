import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../domain/usecase/get_faqs.dart';
import '../bloc/help/help_support_bloc.dart';
import '../widgets/support_info_card.dart';

class HelpSupportSheet extends StatelessWidget {
  const HelpSupportSheet({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
      create: (context) => HelpSupportBloc(getFaqs: sl<GetFaqs>())..add(LoadHelpSupportContent()),
      child: BlocListener<HelpSupportBloc, HelpSupportState>(
        listener: (context, state) {
          if (state is HelpSupportActionFailure) {
            ToastUtils.showErrorToast(message: state.errorMessage);
          }
        },
        child: BlocBuilder<HelpSupportBloc, HelpSupportState>(
          // The builder only rebuilds the UI when necessary
          buildWhen: (previous, current) => current is! HelpSupportActionFailure,
          builder: (context, state) {
            if (state is HelpSupportLoadSuccess) {
              return Container(
                padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, MediaQuery.viewPaddingOf(context).bottom +  24.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.r),
                    topRight: Radius.circular(20.r),
                  ),
                ),
                child: _buildContent(context),
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );

  Widget _buildContent(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    // Get the BLoC instance
    final helpBloc = context.read<HelpSupportBloc>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 10.h),
        Container(
          width: 113.w,
          height: 4.h,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 5),
            borderRadius: BorderRadius.circular(10.r),
          ),
        ),
        SizedBox(height: 16.h),
        Text("Help & support", style: textTheme.headlineSmall?.copyWith(fontSize: 14,fontWeight: FontWeight.w700)),
        SizedBox(height: 16.h),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
            side: BorderSide(color: Colors.grey.shade300),
          ),
          child: ListTile(
            title: Text("Need help? Ask us anything.", style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500,fontSize: 12.sp,color: AppTheme.greyText)),
            subtitle: Text(
              "Check frequently asked questions",
              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600,fontSize: 14.sp),
            ),
            trailing: Icon(Icons.arrow_forward_ios, size: 16.sp, color: Colors.grey.shade700),
            // Dispatch the FaqTapped event
            onTap: () {
              context.push(AppRoutes.faqs);
            },
          ),
        ),
        SizedBox(height: 16.h),
        SupportInfoCard(
          title: "Customer support:",
          subtitle: Constant.supportPhoneNumber,
          icon: Icons.phone_in_talk_outlined,
          // Dispatch the CallSupportTapped event
          onTap: () => helpBloc.add(const CallSupportTapped(phoneNumber: Constant.supportPhoneNumber)),
        ),
        SizedBox(height: 12.h),
        SupportInfoCard(
          title: "Send us e-mail:",
          subtitle: Constant.supportEmail,
          icon: Icons.email_outlined,
          // Dispatch the EmailSupportTapped event
          onTap: () => helpBloc.add(const EmailSupportTapped(emailAddress: Constant.supportEmail)),
        ),
        SizedBox(height: 12.h),
        SupportInfoCard(
          title: "Our website:",
          subtitle: Constant.websiteUrl,
          icon: Icons.language,
          // Dispatch the WebsiteTapped event
          onTap: () => helpBloc.add(const WebsiteTapped(url: Constant.websiteUrl)),
        ),
      ],
    );
  }
}