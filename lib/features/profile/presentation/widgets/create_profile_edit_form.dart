import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/helper/image_upload_helper/view/bloc/image_uploader_bloc.dart';
import '../../../../core/helper/image_upload_helper/view/upload_image_bottom_sheet.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/helper.dart';
import '../../../classified_ads/presentation/widgets/controlled_text_field.dart';
import '../bloc/profile/profile_bloc.dart';
import 'profile_image_widget.dart';

class CreateProfileEditForm extends StatelessWidget {
  const CreateProfileEditForm({super.key});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () {
      // Dismiss keyboard when tapping outside
      FocusScope.of(context).unfocus();
    },
    behavior: HitTestBehavior.opaque,
    child: SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          SizedBox(height: 20.h),
          Center(
            child: BlocBuilder<ProfileBloc, ProfileState>(
              builder: (context, profileState) => ProfileImageWidget(
                imageUrl: "${ApiConstants.s3BucketPathWithoutSlash}${profileState.profileImageUrl ?? ""}",
                onEdit: () {
                  showUploadBottomSheet(
                    imageType: ImageUploadType.profile,
                    context: context,
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 24.h),
          _TitleDropdown(),
          SizedBox(height: 16.h),
          _FirstNameInput(),
          SizedBox(height: 16.h),
          _LastNameInput(),
          SizedBox(height: 16.h),
          _DateOfBirthPicker(),
          SizedBox(height: 16.h),
          _DateOfAnniversaryPicker(),
          SizedBox(height: 16.h),
          _EmailInput(),
          SizedBox(height: 16.h),
          _MobileNumberInput(),
          SizedBox(height: 16.h),
          _GenderDropdown(),
          SizedBox(height: 16.h),
          _OccupationInput(),
          SizedBox(height: 16.h),
          _PanCardInput(),
          SizedBox(height: 16.h),
          Text('Address', style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 14.sp, color: AppTheme.textBlack)),
          SizedBox(height: 16.h),
          _AddressLineOneInput(),
          SizedBox(height: 16.h),
          _AddressLineTwoInput(),
          SizedBox(height: 16.h),
          _CityInput(),
          SizedBox(height: 16.h),
          _StateDropdown(),
          SizedBox(height: 16.h),
          _ZipCodeInput(),
          SizedBox(height: 40.h),
          _SubmitButton(),
          SizedBox(height: 40.h),
        ],
      ),
    ),
    ),
  );
}


Future<void> showUploadBottomSheet({required ImageUploadType imageType, required BuildContext context}) =>
    showModalBottomSheet(
      context: context,
      builder: (_) => BlocProvider.value(
        value: context.read<ImageUploadBloc>(),
        child: ImagePickerBottomSheet(
          imageType: imageType,
          s3BucketPath: Constant.userProfileImage,
        ),
      ),
    );


class _TitleDropdown extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = ['Mr','Mrs','Ms'];
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (p, c) => p.title != c.title || p.kycStatus != c.kycStatus,
      builder: (context, state) {
        final isKycVerified = state.kycStatus == 1;
        return DropdownButtonFormField<String>(
          value: items.contains(state.title) ? state.title : null,
          hint: const Text('Title *'),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
            onChanged: isKycVerified
                ? null
                : (value) {
              if (value != null) {
                context.read<ProfileBloc>().add(ProfileTitleChanged(value));
              }
            },
          decoration: const InputDecoration(labelText: 'Title *'),
        );
      }
    );
  }
}

class _FirstNameInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) => p.firstName != c.firstName || p.kycStatus != c.kycStatus,
    builder: (context, state) {
      final isKycVerified = state.kycStatus == 1;
      return ControlledTextField(
        value: state.firstName,
        enabled: !isKycVerified,
        keyboardType: TextInputType.name,
        onChanged: (value) => context.read<ProfileBloc>().add(ProfileFirstNameChanged(value)),
        decoration: const InputDecoration(labelText: 'First Name *',),
      );
    },
  );
}

class _LastNameInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) => p.lastName != c.lastName || p.kycStatus != c.kycStatus,
    builder: (context, state) {
      final isKycVerified = state.kycStatus == 1;
      return ControlledTextField(
        value: state.lastName,
        enabled: !isKycVerified,
        keyboardType: TextInputType.name,
        onChanged: (value) => context.read<ProfileBloc>().add(ProfileLastNameChanged(value)),
        decoration: const InputDecoration(labelText: 'Last Name *'),
      );
    },
  );
}

class _AddressLineOneInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) => p.addressLineOne != c.addressLineOne || p.kycStatus != c.kycStatus,
    builder: (context, state) {
      final isKycVerified = state.kycStatus == 1;
      return ControlledTextField(
        value: state.addressLineOne ?? '',
        enabled: !isKycVerified,
        onChanged: (value) => context.read<ProfileBloc>().add(AddressLineOneChanged(value)),
        maxLines: 2,
        decoration: const InputDecoration(labelText: 'Address Line 1*', alignLabelWithHint: true),
      );
    },
  );
}

class _AddressLineTwoInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) => p.addressLineTwo != c.addressLineTwo,
    builder: (context, state) => ControlledTextField(
      value: state.addressLineTwo ?? '',
      onChanged: (value) => context.read<ProfileBloc>().add(AddressLineTwoChanged(value)),
      maxLines: 2,
      decoration: const InputDecoration(labelText: 'Address Line 2 (Optional)', alignLabelWithHint: true),
    ),
  );
}

class _PanCardInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) => p.panCard != c.panCard || p.panCardError != c.panCardError || p.kycStatus != c.kycStatus,
    builder: (context, state) {
      final isKycVerified = state.kycStatus == 1;
      return ControlledTextField(
        value: state.panCard ?? '',
        enabled: !isKycVerified,
        maxLength: 10,
        textCapitalization: TextCapitalization.characters,
        onChanged: (value) => context.read<ProfileBloc>().add(PanCardChanged(value)),
        decoration: InputDecoration(labelText: 'PAN Card *',errorText: state.panCardError,counterText: "",),
      );
    },
  );
}


class _OccupationInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) => p.occupation != c.occupation,
    builder: (context, state) => ControlledTextField(
      value: state.occupation ?? '',
      onChanged: (value) => context.read<ProfileBloc>().add(OccupationChanged(value)),
      decoration: const InputDecoration(labelText: 'Occupation'),
    ),
  );
}

class _GenderDropdown extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = ['Male', 'Female', 'Other'];
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (p, c) => p.gender != c.gender || p.kycStatus != c.kycStatus,
      builder: (context, state)
    {
      final isKycVerified = state.kycStatus == 1;
      return DropdownButtonFormField<String>(
        value: items.contains(state.gender) ? state.gender : null,
        hint: const Text('Gender *'),
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: isKycVerified
            ? null
            : (value) {
          if (value != null) {
            context.read<ProfileBloc>().add(ProfileGenderChanged(value));
          }
        },
        decoration: const InputDecoration(labelText: 'Gender *'),
      );
    }
    );
  }
}

class _EmailInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) => p.email != c.email || p.emailError != c.emailError || p.kycStatus != c.kycStatus,
    builder: (context, state) {
      final isKycVerified = state.kycStatus == 1;
      return ControlledTextField(
        value: state.email ?? '',
        enabled: !isKycVerified,
        onChanged: (value) => context.read<ProfileBloc>().add(EmailChanged(value)),
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(labelText: 'Email ID *', errorText: state.emailError),
      );
    },
  );
}

class _StateDropdown extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) => p.state != c.state,
    builder: (context, state) => ControlledTextField(
      value: state.state ?? '',
      onChanged: (value) => context.read<ProfileBloc>().add(StateChanged(value)),
      enabled: false,
      decoration: const InputDecoration(labelText: 'State *'),
    ),
  );
}

class _CityInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) => p.city != c.city,
    builder: (context, state) => ControlledTextField(
      value: state.city ?? '',
      onChanged: (value) => context.read<ProfileBloc>().add(CityChanged(value)),
      enabled: false,
      decoration: const InputDecoration(labelText: 'City'),
    ),
  );
}

class _ZipCodeInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) => p.zipCode != c.zipCode || p.zipCodeError != c.zipCodeError || p.kycStatus != c.kycStatus,
    builder: (context, state) {
      final isKycVerified = state.kycStatus == 1;
      return ControlledTextField(
        value: state.zipCode ?? '',
        onChanged: (value) =>
            context.read<ProfileBloc>().add(ZipCodeChanged(value)),
        maxLength: 6,
        enabled: !isKycVerified,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(labelText: 'Pincode *',
            errorText: state.zipCodeError,
            counterText: ""),
      );
    }
  );
}

class _MobileNumberInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) => p.phoneNumber != c.phoneNumber || p.mobileNumberError != c.mobileNumberError,
    builder: (context, state) => ControlledTextField(
      value: state.phoneNumber ?? '',
      onChanged: (value) => context.read<ProfileBloc>().add(MobileNumberChanged(value)),
      maxLength: 10,
      enabled: false,
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(labelText: 'Mobile Number *', errorText: state.mobileNumberError, counterText: ""),
    ),
  );
}

class _DateOfBirthPicker extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) => p.dateOfBirth != c.dateOfBirth || p.dateOfBirthError != c.dateOfBirthError || p.kycStatus != c.kycStatus,
    builder: (context, state) {
      final isKycVerified = state.kycStatus == 1;
      final controller = TextEditingController(
          text: state.dateOfBirth != null ? DateFormat('dd/MM/yyyy').format(state.dateOfBirth!) : '');
      return TextFormField(
        controller: controller,
        readOnly: true,
        enabled: !isKycVerified,
        decoration: InputDecoration(
          labelText: 'Date of Birth*',
          suffixIcon: const Icon(Icons.calendar_today),
          errorText: state.dateOfBirthError,
        ),
        onTap: () async {
          final date = await Helper.pickAnyDate(context, initialDate: state.dateOfBirth,);
          if (context.mounted && date != null) {
            context.read<ProfileBloc>().add(DateOfBirthChanged(date));
          }
        },
      );
    },
  );
}

class _DateOfAnniversaryPicker extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) =>
    p.dateOfAnniversary != c.dateOfAnniversary || p.dateOfAnniversaryError != c.dateOfAnniversaryError,
    builder: (context, state) {
      final controller = TextEditingController(
          text: state.dateOfAnniversary != null ? DateFormat('dd/MM/yyyy').format(state.dateOfAnniversary!) : '');
      return TextFormField(
        controller: controller,
        readOnly: true,
        decoration: InputDecoration(
          labelText: 'Date of Anniversary',
          suffixIcon: const Icon(Icons.calendar_today),
          errorText: state.dateOfAnniversaryError,
        ),
        onTap: () async {
          final date = await Helper.pickAnyDate(context, initialDate: state.dateOfAnniversary,);
          if (context.mounted && date != null) {
            context.read<ProfileBloc>().add(DateOfAnniversaryChanged(date));
          }
        },
      );
    },
  );
}

class _SubmitButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileBloc, ProfileState>(
    buildWhen: (p, c) => p.formStatus != c.formStatus || p.isFormValid != c.isFormValid || p.hasChanged != c.hasChanged,
    builder: (context, state) {
      if (state.formStatus == FormSubmissionStatus.inProgress) {
        return const Center(child: CircularProgressIndicator());
      }

      final canSubmit = state.isFormValid && state.hasChanged;

      return SizedBox(
        width: double.infinity,
        height: 50.h,
        child: OutlinedButton(
          onPressed: canSubmit
              ? () {
            FocusScope.of(context).unfocus();
            context.read<ProfileBloc>().add(EditFormSubmitted());
          }
              : null,
          style: OutlinedButton.styleFrom(
            disabledForegroundColor: Colors.grey.withAlpha(100),
            side: BorderSide(
              color: canSubmit ? Theme.of(context).primaryColor : Colors.grey,
            ),
          ),
          child: Text(
            'Save changes',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: canSubmit ? Theme.of(context).primaryColor : Colors.grey,
            ),
          ),
        ),
      );
    },
  );
}