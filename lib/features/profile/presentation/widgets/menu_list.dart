import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../onboarding/presentation/screens/help_support_sheet.dart';
import '../../../onboarding/presentation/widgets/terms_and_privacy_sheet_content.dart';
import '../bloc/profile/profile_bloc.dart';
import 'menu_item_without_container.dart';

class MenuList extends StatelessWidget {
  const MenuList({super.key});

  @override
  Widget build(BuildContext context) => Column(
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16.h),
          padding: EdgeInsets.all(16.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha:0.2),
                spreadRadius: 1.r,
                blurRadius: 5.r,
              ),
            ],
          ),
          child: Column(
            children: [
              // InkWell(
              //     onTap: () {
              //       context.push(AppRoutes.languageSelection,extra: false);
              //     },
              //     child: MenuItemWithoutContainer(icon: "assets/images/languages.webp", title: context.loc.changeLanguage)),
              InkWell(
                  onTap: () {
                    context.push(AppRoutes.faqs);
                  },
                  child: const MenuItemWithoutContainer(icon: "assets/images/help-circle.webp", title: "FAQ's")),
              InkWell(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (BuildContext context) => const HelpSupportSheet(),
                    );
                  },
                  child: const MenuItemWithoutContainer(icon: "assets/images/call_grey.webp", title: 'Help and support')),
              InkWell(
                  onTap: () {
                    showTermsAndPrivacyBottomSheet(context);
                  },
                  child: const MenuItemWithoutContainer(icon: "assets/images/file.webp", title: 'Terms and conditions')),
              InkWell(
                  onTap: () {_requestReviewWithContext(context);},
                  child: const MenuItemWithoutContainer(icon: "assets/images/mail.webp", title: 'Feedback')),
              InkWell(
                  onTap: () {
                    _showDeleteAccountDialog(context);
                  },
                  child: const MenuItemWithoutContainer(icon: "assets/images/remove_user.webp", title: 'Delete Account')),
            ],
          ),
        ),
      ],
    );
}


Future<void> _requestReviewWithContext(BuildContext context) async {
  final inAppReview = InAppReview.instance;
  
  try {
    // First try in-app review
    if (await inAppReview.isAvailable()) {
      await inAppReview.requestReview();
      await Future.delayed(const Duration(milliseconds: 500));
      _showReviewFeedbackDialog(context);
    } else {
      _showReviewFeedbackDialog(context);
    }
  } catch (e) {
    _showReviewFeedbackDialog(context);
  }
}

void _showReviewFeedbackDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext dialogContext) => AlertDialog(
      title: const Text('Rate Our App'),
      content: const Text(
        'Thank you for using our app! Would you like to rate us on the App Store/Play Store?',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text('Not Now'),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(dialogContext).pop();
            _openAppStore();
          },
          child: const Text('Rate App'),
        ),
      ],
    ),
  );
}

Future<void> _openAppStore() async {
  final inAppReview = InAppReview.instance;
  
  try {
    if (await inAppReview.isAvailable()) {
      await inAppReview.openStoreListing();
    } else {
      await _openStoreUrl();
    }
  } catch (e) {
    if (kDebugMode) {
      print("Error opening app store: $e");
    }
    await _openStoreUrl();
  }
}

Future<void> _openStoreUrl() async {
  try {
    // Get the app store URL based on platform
    String storeUrl;
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      storeUrl = 'https://apps.apple.com/us/app/faydamx-shop-earn-win/id6752536787';
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      storeUrl = 'https://play.google.com/store/apps/details?id=com.faydamx.fmx';
    } else {
      if (kDebugMode) {
        print("Unsupported platform for app store navigation");
      }
      return;
    }
    
    final Uri url = Uri.parse(storeUrl);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      if (kDebugMode) {
        print("Could not launch store URL: $storeUrl");
      }
    }
  } catch (e) {
    if (kDebugMode) {
      print("Error launching store URL: $e");
    }
  }
}

void _showDeleteAccountDialog(BuildContext context) {
  final profileBloc = context.read<ProfileBloc>();
  
  showDialog(
    context: context,
    builder: (BuildContext dialogContext) => BlocProvider.value(
        value: profileBloc,
        child: BlocListener<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state.deleteAccountStatus == DeleteAccountStatus.success) {
              Navigator.of(context).pop();
              context.go(AppRoutes.login);
            } else if (state.deleteAccountStatus == DeleteAccountStatus.failure) {
              ToastUtils.showErrorToast(message: state.errorMessage ?? "Failed to delete account");
            }
          },
          child: AlertDialog(
            title: const Text('Delete Account'),
            content: const Text(
              'Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently removed.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              BlocBuilder<ProfileBloc, ProfileState>(
                builder: (context, state) => TextButton(
                    onPressed: state.deleteAccountStatus == DeleteAccountStatus.loading
                        ? null
                        : () {
                            context.read<ProfileBloc>().add(DeleteAccountEvent());
                          },
                    child: state.deleteAccountStatus == DeleteAccountStatus.loading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text(
                            'Delete',
                            style: TextStyle(color: Colors.red),
                          ),
                  ),
              ),
            ],
          ),
        ),
      ),
  );
}