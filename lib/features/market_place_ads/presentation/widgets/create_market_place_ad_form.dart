import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/helper/image_upload_helper/view/bloc/image_uploader_bloc.dart';
import '../../../../core/helper/image_upload_helper/view/bloc/image_uploader_state.dart';
import '../../../../core/helper/image_upload_helper/view/image_grid.dart';
import '../../../../core/helper/image_upload_helper/view/upload_image_bottom_sheet.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/helper.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/widgets/custom_drop_down_text_field.dart';
import '../../../../core/widgets/dotted_upload_container.dart';
import '../../../classified_ads/presentation/widgets/controlled_text_field.dart';
import '../../../home/domain/entities/service_category.dart';
import '../bloc/create_product/create_market_place_ad_bloc.dart';

class CreateMarketPlaceAdForm extends StatelessWidget {
  const CreateMarketPlaceAdForm({super.key});

  @override
  Widget build(BuildContext context) => BlocListener<ImageUploadBloc, ImageUploadState>(
    listener: (context, imageState) {
      if (imageState is ImageUploadSuccess) {
        if (imageState.imageUploadType == ImageUploadType.product) {
          context.read<CreateMarketPlaceAdBloc>().add(AddProductImage(imageState.imagePath),
          );
        }
      } else if (imageState is ImageUploadFailure) {
        ToastUtils.showErrorToast(message: imageState.error);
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
              SizedBox(height: 20.h),
              _TitleInput(),
              SizedBox(height: 16.h),
              _SelectCategory(),
              SizedBox(height: 16.h),
              _SellingPriceInput(),
              SizedBox(height: 16.h),
              _AboutInput(),
              SizedBox(height: 16.h),
              Text('Address',  style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 14.sp,color: AppTheme.textBlack)),
              SizedBox(height: 16.h),
              _StateDropdown(),
              SizedBox(height: 16.h),
              _ZipCodeInput(),
              SizedBox(height: 16.h),
              _CityInput(),
              SizedBox(height: 16.h),
              _AddressInput(),
              SizedBox(height: 16.h),
              Text('Contact Details',  style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 14.sp,color: AppTheme.textBlack)),
              SizedBox(height: 16.h),
              _MobileNumberInput(),
              SizedBox(height: 16.h),
              _AlternateMobileInput(),
              SizedBox(height: 16.h),
              _WhatsappNumberInput(),
              SizedBox(height: 16.h),
              Text('Publish Period',  style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 14.sp,color: AppTheme.textBlack)),
              SizedBox(height: 16.h),
              _StartDatePicker(),
              SizedBox(height: 16.h),
              _EndDatePicker(),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Text('Product photos',  style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 14.sp,color: AppTheme.textBlack)),
                  SizedBox(width: 4.w,),
                  Text('(Max 6)',style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.greyText
                  ),)
                ],
              ),
              SizedBox(height: 6.h,),
              _ProductPhoto(),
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

class _ProductPhoto extends StatelessWidget{
  @override
  Widget build(BuildContext context)=> BlocBuilder<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
    builder: (context, state) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DottedImageUploadContainer(onTap: (){
          if((state.images.length) < 6) {
            showUploadBottomSheet(
                context: context, imageType: ImageUploadType.product);
          }else{
            ToastUtils.showErrorToast(message: 'You have exceed your product photos limit');
          }
        }),
        SizedBox(height: 6.h,),
        ImageGridView(images: state.images,),
      ],
    ),
  );
  Future showUploadBottomSheet({required BuildContext context,required ImageUploadType imageType}) => showModalBottomSheet(
    context: context,
    builder:
        (_) => BlocProvider.value(
      value: context.read<ImageUploadBloc>(),
      child: ImagePickerBottomSheet(
        imageType: imageType,
        s3BucketPath: Constant.marketPlaceS3Bucket,
        allowMultiple: true // allow to select multiple images from gallery,
      ),
    ),
  );
}

class _TitleInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
    buildWhen: (p, c) => p.title != c.title,
    builder: (context, state) => ControlledTextField(
      value: state.title,
      onChanged: (title) => context.read<CreateMarketPlaceAdBloc>().add(TitleChanged(title)),
      decoration: const InputDecoration(labelText: 'Title *'),
    ),
  );
}
class _SelectCategory extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
    buildWhen: (p, c) => p.serviceCategoriesList != c.serviceCategoriesList,
    builder: (context, state) => SearchableSingleSelectInput(
      items: state.serviceCategoriesList.map((e) => e.name ?? '').toList() ?? [],
      onChanged: (value) {
        final selectedCategory = state.serviceCategoriesList.firstWhere(
              (element) => element.name == value,
          orElse: () => ServiceCategory(id: '', name: '', logo: ''),
        );
        context.read<CreateMarketPlaceAdBloc>().add(CategoryChanged(selectedCategory));
      },
      selectedValue: state.serviceCategory,
      labelText: 'Select Category *',
      hintText: 'Select Category',
    ),
  );
}

class _StartDatePicker extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
    buildWhen: (p, c) => p.adsStartDate != c.adsStartDate || p.startDateError != c.startDateError,
    builder: (context, state) {
      final controller = TextEditingController(text: state.adsStartDate?.toLocal().toString().split(' ')[0]);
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
          final date = await Helper.pickDateTime(
            context,
            firstDate: DateTime(today.year, today.month, today.day),
          );
          if (context.mounted && date != null) {
            context.read<CreateMarketPlaceAdBloc>().add(StartDateChanged(date));
          }
        },
      );
    },
  );
}

class _EndDatePicker extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
    buildWhen: (p, c) => p.adsEndDate != c.adsEndDate || p.endDateError != c.endDateError,
    builder: (context, state) {
      final controller = TextEditingController(text: state.adsEndDate?.toLocal().toString().split(' ')[0]);
      return TextFormField(
        controller: controller,
        readOnly: true,
        decoration: InputDecoration(
          labelText: 'Ends Date & Time',
          suffixIcon: const Icon(Icons.calendar_today),
          errorText: state.endDateError,
        ),
        onTap: () async {
          final startDate =
              context.read<CreateMarketPlaceAdBloc>().state.adsStartDate;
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
            context.read<CreateMarketPlaceAdBloc>().add(EndDateChanged(date));
          }
        },
      );
    },
  );
}



class _SellingPriceInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
    buildWhen: (p, c) => p.sellingPrice != c.sellingPrice || p.sellingPriceError != c.sellingPriceError,
    builder: (context, state) => ControlledTextField(
      value: (state.sellingPrice ?? "").toString(),
      onChanged: (value) => context.read<CreateMarketPlaceAdBloc>().add(SellingPriceChanged(value)),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(labelText: 'Selling Price (₹)',errorText: state.sellingPriceError),
    ),
  );
}
class _AboutInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
    buildWhen: (p, c) => p.description != c.description,
    builder: (context, state) => ControlledTextField(
      value: state.description ?? "",
      onChanged: (value) => context.read<CreateMarketPlaceAdBloc>().add(AboutChanged(value)),
      maxLines: 4,
      decoration: const InputDecoration(labelText: 'Description',alignLabelWithHint: true),
    ),
  );
}

class _StateDropdown extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
    buildWhen: (p, c) => p.state != c.state,
    builder: (context, state) => ControlledTextField(
      value: state.state.toString(),
      onChanged: (value) => context.read<CreateMarketPlaceAdBloc>().add(StateChanged(value)),
      enabled: false,
      decoration: const InputDecoration(labelText: 'State *'),
    ),
  );
}

class _CityInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
    buildWhen: (p, c) => p.cityName != c.cityName,
    builder: (context, state) => ControlledTextField(
      value: state.cityName,
      enabled: false,
      onChanged: (value) => context.read<CreateMarketPlaceAdBloc>().add(CityChanged(value)),
      decoration: const InputDecoration(labelText: 'City'),
    ),
  );
}
class _AddressInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
    buildWhen: (p, c) => p.address != c.address,
    builder: (context, state) => ControlledTextField(
      value: state.address ?? '',
      onChanged: (value) => context.read<CreateMarketPlaceAdBloc>().add(AddressChanged(value)),
      maxLines: 4,
      decoration: const InputDecoration(labelText: 'House no, Street and locality',alignLabelWithHint: true),
    ),
  );
}
class _AlternateMobileInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
    buildWhen: (p, c) => p.alternatePhone != c.alternatePhone || p.mobileNumberError != c.mobileNumberError,
    builder: (context, state) => ControlledTextField(
      value: state.alternatePhone ?? '',
      maxLength: 10,
      onChanged: (value) => context.read<CreateMarketPlaceAdBloc>().add(AlternateMobileChanged(value)),
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(labelText: 'Alternate Number', counterText: "",errorText: state.mobileNumberError,errorMaxLines: 2),
    ),
  );
}
class _WhatsappNumberInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
    buildWhen: (p, c) => p.whatsAppNo != c.whatsAppNo,
    builder: (context, state) => ControlledTextField(
      value: state.whatsAppNo ?? '',
      maxLength: 10,
      onChanged: (value) => context.read<CreateMarketPlaceAdBloc>().add(WhatsappNumberChanged(value)),
      keyboardType: TextInputType.phone,
      decoration: const InputDecoration(labelText: 'WhatsApp Number', counterText: ""),
    ),
  );
}

class _ZipCodeInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
    buildWhen: (p, c) => p.zipCode != c.zipCode || p.zipCodeError != c.zipCodeError,
    builder: (context, state) => ControlledTextField(
      value: state.zipCode,
      maxLength: 6,
      onChanged: (value) => context.read<CreateMarketPlaceAdBloc>().add(ZipCodeChanged(value)),
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
          labelText: 'Zip code *',
          errorText: state.zipCodeError,
          counterText: ""
      ),
    ),
  );
}
class _MobileNumberInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocBuilder<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
    buildWhen: (p, c) => p.phone != c.phone,
    builder: (context, state) => ControlledTextField(
      value: state.phone,
      maxLength: 10,
      enabled: false,
      onChanged: (value) => context.read<CreateMarketPlaceAdBloc>().add(MobileNumberChanged(value)),
      keyboardType: TextInputType.phone,
      decoration: const InputDecoration(
          labelText: 'Mobile Number *',
          counterText: ""
      ),
    ),
  );
}

class _SubmitButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BlocSelector<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState, ({FormStatus status, bool isFormValid})>(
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
            context.read<CreateMarketPlaceAdBloc>().add(FormSubmitted());
          }
              : null,
          style: OutlinedButton.styleFrom(
            disabledForegroundColor: Colors.grey.withValues(alpha: 0.38),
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
