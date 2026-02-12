import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/helper/image_upload_helper/view/bloc/image_uploader_bloc.dart';
import '../../../../core/helper/image_upload_helper/view/bloc/image_uploader_state.dart';
import '../../../../core/helper/image_upload_helper/view/upload_image_bottom_sheet.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/helper.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/widgets/custom_network_image.dart';
import '../bloc/create_ad/create_ad_bloc.dart';
import 'controlled_text_field.dart';

class CreateAdForm extends StatelessWidget {
  const CreateAdForm({super.key});

  @override
  Widget build(BuildContext context) => BlocListener<ImageUploadBloc, ImageUploadState>(
    listener: (context, state) {
      if(state is ImageUploadSuccess){
        if(state.imageUploadType == ImageUploadType.classifiedProfile){
          context.read<CreateAdBloc>().add(ClassifiedProfileImage(state.imagePath));
        }
      }
    },
    child: GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),
              _ClassifiedProfileImage(),
              SizedBox(height: 24.h),
              _TitleInput(),
              SizedBox(height: 16.h),
              _CompanyInput(),
              SizedBox(height: 16.h),
              _ExperienceInput(),
              SizedBox(height: 16.h),
              _JobTypeDropdown(),
              SizedBox(height: 16.h),
              _MonthlyIncomeInput(),
              SizedBox(height: 16.h),
              _AboutInput(),
              SizedBox(height: 16.h),
              Text('Address', style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 14.sp, color: AppTheme.textBlack)),
              SizedBox(height: 16.h),
              _StateDropdown(),
              SizedBox(height: 16.h),
              _ZipCodeInput(),
              SizedBox(height: 16.h),
              _CityInput(),
              SizedBox(height: 16.h),
              _AddressInput(),
              SizedBox(height: 16.h),
              Text('Contact Details', style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 14.sp, color: AppTheme.textBlack)),
              SizedBox(height: 16.h),
              _MobileNumberInput(),
              SizedBox(height: 16.h),
              _AlternateMobileInput(),
              SizedBox(height: 16.h),
              _WhatsappNumberInput(),
              SizedBox(height: 16.h),
              _EmailInput(),
              SizedBox(height: 16.h),
              Text('Publish Period', style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 14.sp, color: AppTheme.textBlack)),
              SizedBox(height: 16.h),
              _StartDatePicker(),
              SizedBox(height: 16.h),
              _EndDatePicker(),
              SizedBox(height: 40.h),
              _SubmitButton(),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    ),
  );
}

class _ClassifiedProfileImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      BlocBuilder<CreateAdBloc, CreateAdState>(
        buildWhen: (p, c) => p.profileImage != c.profileImage,
        builder: (context, state) =>
            Center(
              child: InkWell(
                onTap: () => showUploadBottomSheet(context: context, imageType: ImageUploadType.classifiedProfile),
                child: Column(
                  children: [
                    (state.profileImage?.isNotEmpty == true || state.profileImage != null)
                        ? Stack(
                      children: [
                        CustomNetworkImage(
                          width: 90.w,
                          height: 90.h,
                          imageUrl: ApiConstants.s3BucketPathWithoutSlash + (state.profileImage ?? ""),
                          isCircular: true,
                        ),
                        Positioned(
                          bottom: 6.h,
                          right: 0.w,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              shape: BoxShape.circle,
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(2.0.r),
                              child: Icon(Icons.edit, size: 24.r),
                            ),
                          ),
                        ),
                      ],
                    )
                        : Container(
                      width: 90.w,
                      height: 90.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppTheme.color1E1E1E),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.add),
                            Text(
                              'Photo',
                              style: Theme
                                  .of(context)
                                  .textTheme
                                  .labelMedium
                                  ?.copyWith(
                                fontWeight: FontWeight.w400,
                                color: AppTheme.color7D7D7D,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
      );

  Future showUploadBottomSheet(
      {required BuildContext context, required ImageUploadType imageType}) =>
      showModalBottomSheet(
        context: context,
        builder:
            (_) =>
            BlocProvider.value(
              value: context.read<ImageUploadBloc>(),
              child: ImagePickerBottomSheet(
                imageType: imageType,
                s3BucketPath: Constant.classifiedS3Bucket,
              ),
            ),
      );
}


class _TitleInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.title != c.title,
    builder: (context, state) => ControlledTextField(
      value: state.title,
      onChanged: (value) => context.read<CreateAdBloc>().add(TitleChanged(value)),
      decoration: const InputDecoration(labelText: 'Title *'),
    ),
  );
}

class _CompanyInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.company != c.company,
    builder: (context, state) => ControlledTextField(
      value: state.company,
      onChanged: (value) => context.read<CreateAdBloc>().add(CompanyChanged(value)),
      decoration: const InputDecoration(labelText: 'Company/firm/store *'),
    ),
  );
}

class _ExperienceInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.experience != c.experience || p.experienceError != c.experienceError,
    builder: (context, state) => ControlledTextField(
      value: state.experience == 0 ? '' : state.experience.toString(),
      onChanged: (value) => context.read<CreateAdBloc>().add(ExperienceChanged(value)),
      maxLength: 2,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: 'Total Experience', counterText: "",errorText: state.experienceError),
    ),
  );
}

class _EmailInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.email != c.email || p.emailError != c.emailError,
    builder: (context, state) => ControlledTextField(
      value: state.email,
      onChanged: (value) => context.read<CreateAdBloc>().add(EmailChanged(value)),
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(labelText: 'Email ID *', errorText: state.emailError),
    ),
  );
}

class _MonthlyIncomeInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.monthlyIncome != c.monthlyIncome,
    builder: (context, state) => ControlledTextField(
      value: state.monthlyIncome == 0 ? '' : state.monthlyIncome.toString(),
      onChanged: (value) {
        final income = num.tryParse(value) ?? 0;
        context.read<CreateAdBloc>().add(MonthlyIncomeChanged(income));
      },
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(labelText: 'Monthly Income (₹)'),
    ),
  );
}

class _AboutInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.about != c.about,
    builder: (context, state) => ControlledTextField(
      value: state.about,
      onChanged: (value) => context.read<CreateAdBloc>().add(AboutChanged(value)),
      maxLines: 4,
      decoration: const InputDecoration(labelText: 'About Role & requirement *', alignLabelWithHint: true),
    ),
  );
}

class _StateDropdown extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.state != c.state,
    builder: (context, state) => ControlledTextField(
      value: state.state.toString(),
      onChanged: (value) => context.read<CreateAdBloc>().add(StateChanged(value)),
      enabled: false,
      decoration: const InputDecoration(labelText: 'State *'),
    ),
  );
}

class _CityInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.city != c.city,
    builder: (context, state) => ControlledTextField(
      value: state.city,
      onChanged: (value) => context.read<CreateAdBloc>().add(CityChanged(value)),
      enabled: false,
      decoration: const InputDecoration(labelText: 'City'),
    ),
  );
}

class _AddressInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.address != c.address,
    builder: (context, state) => ControlledTextField(
      value: state.address,
      onChanged: (value) => context.read<CreateAdBloc>().add(AddressChanged(value)),
      maxLines: 4,
      decoration: const InputDecoration(labelText: 'House no, Street and locality', alignLabelWithHint: true),
    ),
  );
}

class _AlternateMobileInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.alternateMobile != c.alternateMobile || p.mobileNumberError != c.mobileNumberError,
    builder: (context, state) => ControlledTextField(
      value: state.alternateMobile,
      onChanged: (value) => context.read<CreateAdBloc>().add(AlternateMobileChanged(value)),
      maxLength: 10,
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(labelText: 'Alternate Number', errorText: state.mobileNumberError, counterText: "",errorMaxLines: 2),
    ),
  );
}

class _WhatsappNumberInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.whatsappNumber != c.whatsappNumber,
    builder: (context, state) => ControlledTextField(
      value: state.whatsappNumber,
      onChanged: (value) => context.read<CreateAdBloc>().add(WhatsappNumberChanged(value)),
      maxLength: 10,
      keyboardType: TextInputType.phone,
      decoration: const InputDecoration(labelText: 'WhatsApp Number', counterText: ""),
    ),
  );
}

class _ZipCodeInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.zipCode != c.zipCode || p.zipCodeError != c.zipCodeError,
    builder: (context, state) => ControlledTextField(
      value: state.zipCode,
      onChanged: (value) => context.read<CreateAdBloc>().add(ZipCodeChanged(value)),
      maxLength: 6,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: 'Zip code *', errorText: state.zipCodeError, counterText: ""),
    ),
  );
}

class _MobileNumberInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.mobileNumber != c.mobileNumber,
    builder: (context, state) => ControlledTextField(
      value: state.mobileNumber,
      onChanged: (value) => context.read<CreateAdBloc>().add(MobileNumberChanged(value)),
      maxLength: 10,
      enabled: false,
      keyboardType: TextInputType.phone,
      decoration: const InputDecoration(labelText: 'Mobile Number *', counterText: ""),
    ),
  );
}

class _JobTypeDropdown extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = ['Full-time', 'Part-time', 'Contract', 'Internship'];
    return BlocBuilder<CreateAdBloc, CreateAdState>(
      buildWhen: (p, c) => p.jobType != c.jobType,
      builder: (context, state) => DropdownButtonFormField<String>(
        value: state.jobType,
        items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        onChanged: (value) {
          if (value != null) {
            context.read<CreateAdBloc>().add(JobTypeChanged(value));
          }
        },
        decoration: const InputDecoration(labelText: 'Job Type'),
      ),
    );
  }
}
class _StartDatePicker extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.startDate != c.startDate || p.startDateError != c.startDateError,
    builder: (context, state) {
      final controller = TextEditingController(text: state.startDate?.toLocal().toString().split(' ')[0]);
      return TextFormField(
        controller: controller,
        readOnly: true,
        decoration: InputDecoration(
          labelText: 'Starts Date & Time',
          suffixIcon: const Icon(Icons.calendar_today),
          errorText: state.startDateError,
        ),
        onTap: () async {
          final today = DateTime.now();
          final date = await Helper.pickDateTime(context, firstDate: DateTime(today.year, today.month, today.day),);
          if (context.mounted && date != null) {
            context.read<CreateAdBloc>().add(StartDateChanged(date));
          }
        },
      );
    },
  );
}

class _EndDatePicker extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateAdBloc, CreateAdState>(
    buildWhen: (p, c) => p.endDate != c.endDate || p.endDateError != c.endDateError,
    builder: (context, state) {
      final controller = TextEditingController(text: state.endDate?.toLocal().toString().split(' ')[0]);
      return TextFormField(
        controller: controller,
        readOnly: true,
        decoration: InputDecoration(
          labelText: 'Ends Date & Time',
          suffixIcon: const Icon(Icons.calendar_today),
          errorText: state.endDateError,
        ),
        onTap: () async {
          final startDate = context.read<CreateAdBloc>().state.startDate;
          if (startDate == null) {
            ToastUtils.showErrorToast(message: 'Please select start date first');
            return;
          }
          final minEndDate = startDate.add(const Duration(days: 1));
          final normalizedMinEndDate = DateTime(
            minEndDate.year,
            minEndDate.month,
            minEndDate.day,
          );
          final date = await Helper.pickDateTime(
            context,
            firstDate: normalizedMinEndDate,
            initialDate: normalizedMinEndDate,
          );
          if (context.mounted && date != null) {
            context.read<CreateAdBloc>().add(EndDateChanged(date));
          }
        },
      );
    },
  );
}

class _SubmitButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocSelector<CreateAdBloc, CreateAdState, ({FormStatus status, bool isFormValid})>(
    selector: (state) => (status: state.status, isFormValid: state.isFormValid),
    builder: (context, state) {
      if (state.status == FormStatus.loading) {
        return const Center(child: CircularProgressIndicator());
      }

      return SizedBox(
        width: double.infinity,
        height: 50.h,
        child: OutlinedButton(
          onPressed: state.isFormValid
              ? () {
            FocusScope.of(context).unfocus();
            context.read<CreateAdBloc>().add(FormSubmitted());
          }
              : null,
          style: OutlinedButton.styleFrom(
            disabledForegroundColor: Colors.grey.withAlpha(100),
            side: BorderSide(
              color: state.isFormValid ? Theme.of(context).primaryColor : Colors.grey,
            ),
          ),
          child: Text(
            'Send for Approval',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: state.isFormValid ? Theme.of(context).primaryColor : Colors.grey,
            ),
          ),
        ),
      );
    },
  );
}
