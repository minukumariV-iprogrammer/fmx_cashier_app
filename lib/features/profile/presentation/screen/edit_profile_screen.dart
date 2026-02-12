import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/helper/confetti/confetti_helper.dart' deferred as confetti_helper;
import '../../../../core/helper/confetti/coupons_confetti.dart';
import '../../../../core/helper/image_upload_helper/view/bloc/image_uploader_bloc.dart';
import '../../../../core/helper/image_upload_helper/view/bloc/image_uploader_state.dart';
import '../../../../core/helper/image_upload_helper/view/upload_image_bottom_sheet.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../domain/entities/user_profile.dart';
import '../bloc/profile/profile_bloc.dart';
import '../widgets/create_profile_edit_form.dart';
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {


  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = GoRouterState.of(context);
      final data = state.extra as Map<String, dynamic>;
      final UserProfile userProfile = data['userProfile'];
      context.read<ProfileBloc>().add(LoadProfileData(userProfile));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    late OverlayEntry entry;
    final bloc = context.watch<ProfileBloc>();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop,_)async{
        if (didPop) return;
        onBackPress(bloc);
        },
      child: ScreenWrapper(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 10.h, left: 16.w, right: 16.w, bottom: 10.h),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => onBackPress(bloc),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  Text('Personal Details',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppTheme.textBlack,
                        fontWeight: FontWeight.w500,
                        fontSize: 13.sp
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
            BlocListener<ImageUploadBloc, ImageUploadState>(
              listener: (context, imageState) {
                if (imageState is ImageUploadSuccess) {
                  if (imageState.imageUploadType == ImageUploadType.profile) {
                    context.read<ProfileBloc>().add(UpdateImageUrl(imageState.imagePath),
                    );
                  }
                } else if (imageState is ImageUploadFailure) {
                  ToastUtils.showErrorToast(message: imageState.error);
                }
              },
              child: BlocConsumer<ProfileBloc, ProfileState>(
              listener: (context, state) async {
                await confetti_helper.loadLibrary();
                if (state.formStatus == FormSubmissionStatus.success) {
                  if(state.saveProfileEntity?.isWelcomeBonusGiven ?? false){
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      entry =  confetti_helper.ConfettiBaseScreen.showRewardDialog(
                          context: context, screen: CouponsConfetti(
                        coins: state.saveProfileEntity?.welcomeBonusCoinsGiven ?? 0,
                        coupons: 0,
                        onClose: () {
                          ToastUtils.showSuccessToast(message: "Profile updated successfully.");
                          entry.remove();
                          context.pop();
                        },));
                    });
                  }else {
                    ToastUtils.showSuccessToast(message: "Profile updated successfully.");
                    context.pop();
                  }
                }
                else if (state.formStatus == FormSubmissionStatus.failure) {
                  ToastUtils.showErrorToast(message: state.errorMessage);
                } else if (state.formStatus == FormSubmissionStatus.invalid) {
                  ToastUtils.showToast(message: "Please fill all required fields.");
                }
              },
              builder: (context, state)=> const Expanded(child: CreateProfileEditForm()),
            ),
            ),
          ],
        ),
      ),
    );
  }
  Future<void> onBackPress(ProfileBloc bloc)async{
    if (!bloc.state.hasChanged) {
      context.pop();
      return;
    }
    final shouldLeave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Discard changes?'),
        content: const Text('You have unsaved changes. Are you sure you want to go back?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.pop();
              context.pop();
            },
            child: const Text('Discard'),
          ),
        ],
      ),
    );

    if (shouldLeave == true) {
      if(context.mounted){
        context.pop();
      }

    }
  }
}
