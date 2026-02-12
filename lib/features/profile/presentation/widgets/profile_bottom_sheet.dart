import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import ScreenUtil
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/helper/confetti/confetti_helper.dart' deferred as confetti_helper;
import '../../../../core/helper/confetti/coupons_confetti.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../../../core/utils/helper.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../domain/entities/user_profile.dart';
import '../bloc/profile/profile_bloc.dart';

class ProfileBottomSheetContent extends StatelessWidget {
  final Future<void> Function(UserProfile userProfile) onSave;
  const ProfileBottomSheetContent({
    required this.onSave,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    late OverlayEntry entry;
    final saveData = sl<SaveSecureDataUseCase>();
    final keyboardInset = MediaQuery.of(context).viewPadding.bottom;
    final bottomPaddingValue = keyboardInset > 0 ? keyboardInset + 20.h : 20.h;

    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) async {
        await confetti_helper.loadLibrary();
        if (state.formStatus == FormSubmissionStatus.success) {
          if (state.saveProfileEntity?.isWelcomeBonusGiven ?? false) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              entry = confetti_helper.ConfettiBaseScreen.showRewardDialog(
                context: context,
                screen: CouponsConfetti(
                  coins: state.saveProfileEntity?.welcomeBonusCoinsGiven ?? 0,
                  coupons: 0,
                  onClose: () async {
                    ToastUtils.showSuccessToast(message: "Profile Saved successfully.");
                    await saveData(key: SharedPreferenceKeys.newUserKey, value: 'false');
                    // Clear the "remind me later" flag since profile is now completed
                    await saveData(key: SharedPreferenceKeys.personalDetailsRemindLater, value: 'false');
                    entry.remove();
                    if (context.mounted) {
                      context.pop();
                    }
                  },
                ),
              );
            });
          } else {
            ToastUtils.showSuccessToast(message: "Profile Saved successfully.");
            await saveData(key: SharedPreferenceKeys.newUserKey, value: 'false');
            // Clear the "remind me later" flag since profile is now completed
            await saveData(key: SharedPreferenceKeys.personalDetailsRemindLater, value: 'false');
            if (context.mounted) {
              context.pop();
            }
          }
        } else if (state.formStatus == FormSubmissionStatus.failure) {
          ToastUtils.showErrorToast(message: state.errorMessage ?? "Something went wrong.");
        }
      },
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
          ),
          padding: EdgeInsets.only(bottom: bottomPaddingValue),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 114.w,
                height: 4.h,
                margin: EdgeInsets.symmetric(vertical: 8.h),
                decoration: BoxDecoration(
                  color: AppTheme.textBlack,
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  children: [
                    CircleAvatar(radius: 32.r, child: Image.asset('assets/images/profile_ic.webp')),
                    SizedBox(height: 12.h),
                    Text('Your Profile', style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 14.sp, fontWeight: FontWeight.w700)),
                    SizedBox(height: 4.h),
                    Text('Share your details', style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 12.sp, color: AppTheme.textBlack, fontWeight: FontWeight.w400)),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
              Container(
                height: 51.h,
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(255, 255, 171, 0),
                      Color.fromARGB(255, 254, 139, 0),
                    ],
                  ),
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppTheme.textBlack, fontWeight: FontWeight.w400, fontSize: 12.sp),
                          children: [
                            TextSpan(text: 'Earn 20 FaydaCoins', style: Theme.of(context).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700)),
                            const TextSpan(text: ' on completion. '),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Image.asset('assets/images/mx_rs.webp', height: 37.h)
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  children: [
                    SizedBox(height: 24.h),
                    const _TitleInput(),
                    SizedBox(height: 16.h),
                    const _FirstNameInput(),
                    SizedBox(height: 16.h),
                    const _LastNameInput(),
                    SizedBox(height: 16.h),
                    const _DobInput(),
                    SizedBox(height: 24.h),
                    const _GenderSelector(),
                    SizedBox(height: 32.h),
                    _SubmitButton(onSave),
                    SizedBox(height: 8.h),
                    TextButton(
                      onPressed: () async {
                        // Save flag to indicate user clicked "Remind me later"
                        await saveData(key: SharedPreferenceKeys.personalDetailsRemindLater, value: 'true');
                        if (context.mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                      child: Text('Remind me later', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppTheme.primaryColor, fontSize: 16.sp)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TitleInput extends StatelessWidget {
  const _TitleInput();
  @override
  Widget build(BuildContext context) {
    const items = ['Mr','Mrs','Ms'];
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (p, c) => p.title != c.title,
      builder: (context, state) => DropdownButtonFormField<String>(
          value: state.title.isNotEmpty ? state.title : null,
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (value) {
            if (value != null) {
              context.read<ProfileBloc>().add(ProfileTitleChanged(value));
            }
          },
          decoration: InputDecoration(
            labelText: 'Title*',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
          ),
        ),
    );
  }
}

class _FirstNameInput extends StatelessWidget {
  const _FirstNameInput();
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (p, c) => p.firstName != c.firstName,
      builder: (context, state) => TextField(
          onChanged: (firstName) => context.read<ProfileBloc>().add(ProfileFirstNameChanged(firstName)),
          decoration: InputDecoration(
            labelText: 'First Name*',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
          ),
        ),
    );
}

class _LastNameInput extends StatelessWidget {
  const _LastNameInput();
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (p, c) => p.lastName != c.lastName,
      builder: (context, state) => TextField(
          onChanged: (lastName) => context.read<ProfileBloc>().add(ProfileLastNameChanged(lastName)),
          decoration: InputDecoration(
            labelText: 'Last Name*',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
          ),
        ),
    );
}

class _DobInput extends StatelessWidget {
  const _DobInput();
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) => p.dob != c.dob || p.dateOfBirthError != c.dateOfBirthError,
    builder: (context, state) => TextField(
      controller: TextEditingController(text: state.dob),
      readOnly: true,
      decoration: InputDecoration(
        labelText: 'Date of Birth*',
        hintText: 'DD/MM/YYYY',
        errorText: state.dateOfBirthError,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
        suffixIcon: const Icon(Icons.calendar_today),
      ),
      onTap: () async {
        final pickedDate = await Helper.pickAnyDate(context);
        if (pickedDate != null && context.mounted) {
          final formattedDate = DateFormat('dd/MM/yyyy').format(pickedDate);
          context.read<ProfileBloc>().add(ProfileDobChanged(formattedDate));
        }
      },
    ),
  );
}

class _GenderSelector extends StatelessWidget {
  const _GenderSelector();
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (previous, current) => previous.gender != current.gender,
    builder: (context, state) => Row(
      children: [
        Expanded(child: _GenderButton(label: 'Female', emoji: '👩', isSelected: state.gender == 'Female', onTap: () => context.read<ProfileBloc>().add(const ProfileGenderChanged('Female')))),
        SizedBox(width: 16.w),
        Expanded(child: _GenderButton(label: 'Male', emoji: '👨', isSelected: state.gender == 'Male', onTap: () => context.read<ProfileBloc>().add(const ProfileGenderChanged('Male')))),
      ],
    ),
  );
}

class _GenderButton extends StatelessWidget {
  final String label;
  final String emoji;
  final bool isSelected;
  final VoidCallback onTap;

  const _GenderButton({required this.label, required this.emoji, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(8.r),
    child: Container(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue.shade50 : Colors.white,
        border: Border.all(color: isSelected ? AppTheme.primaryColor : Colors.grey.shade400, width: 1.5),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Text(emoji, style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 20.sp,fontWeight: FontWeight.w400)), SizedBox(width: 8.w), Text(label, style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500))],
      ),
    ),
  );
}


class _SubmitButton extends StatelessWidget {
  final Future<void> Function(UserProfile userProfile) onSave;
  const _SubmitButton(this.onSave);
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (previous, current) =>
    previous.formStatus != current.formStatus ||
        previous.title != current.title ||
        previous.firstName != current.firstName ||
        previous.lastName != current.lastName ||
        previous.dob != current.dob || previous.gender != current.gender,
    builder: (context, state) {
      final isFormValid = state.title.isNotEmpty && state.firstName.isNotEmpty && state.lastName.isNotEmpty && state.dob.isNotEmpty && state.gender.isNotEmpty;;

      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: isFormValid ? () => context.read<ProfileBloc>().add(ProfileSubmitted(onSaveCallback: onSave)) : null,
          style: ElevatedButton.styleFrom(
            disabledBackgroundColor: Colors.grey,
            disabledForegroundColor: Colors.white,
            backgroundColor: state.formStatus == FormSubmissionStatus.inProgress ? Colors.grey : AppTheme.primaryColor,
          ),
          child: state.formStatus == FormSubmissionStatus.inProgress
              ? SizedBox(
            height: 24,
            width: 24,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).colorScheme.onPrimary),
            ),
          )
              : Text('Start Your Journey', style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 16.sp, color: Colors.white)),
        ),
      );
    },
  );
}


