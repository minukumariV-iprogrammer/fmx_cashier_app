import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/constant.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../../core/helper/confetti/confetti_helper.dart' deferred as confetti_helper;
import '../../../../../core/helper/confetti/superb_confetti.dart';
import '../../../../../core/helper/image_upload_helper/view/bloc/image_uploader_bloc.dart';
import '../../../../../core/helper/image_upload_helper/view/bloc/image_uploader_state.dart';
import '../../../../../core/helper/image_upload_helper/view/image_grid.dart';
import '../../../../../core/helper/image_upload_helper/view/upload_image_bottom_sheet.dart'
    show ImagePickerBottomSheet, ImageUploadType;
import '../../../../../core/navigation/app_routers.dart';
import '../../../../../core/network/api_constants.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/utils/asset_utils.dart';
import '../../../../../core/utils/toast_utils.dart';
import '../../../../../core/widgets/common_time_picker.dart';
import '../../../../../core/widgets/custom_drop_down_text_field.dart';
import '../../../../../core/widgets/custom_network_image.dart';
import '../../../../../core/widgets/dotted_upload_container.dart';
import '../../../../../core/widgets/image_preview_dialog.dart';
import '../../../../../core/widgets/multi_select_input.dart';
import '../../../../../core/widgets/screen_wrapper.dart';
import '../../../../home/presentation/widgets/footer_widget.dart';
import '../../../../home/presentation/widgets/need_help_card.dart';
import '../../../data/models/sp_category_model.dart';
import '../../../domain/entities/service_provider_enitity.dart';
import '../../../widgets/week_days_checkbox.dart';
import '../../helper/extensions/request_status_extensions.dart';
import '../bloc/my_role_bloc.dart';

class MyRoleScreen extends StatelessWidget {
  const MyRoleScreen({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => sl<MyRoleBloc>()),
      BlocProvider(create: (_) => sl<ImageUploadBloc>()),

    ],
    child: const MyRoleView(),
  );
}

class MyRoleView extends StatefulWidget {
  const MyRoleView({super.key});

  @override
  State<MyRoleView> createState() => _MyRoleViewState();
}

class _MyRoleViewState extends State<MyRoleView> {
  final _formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final experienceController = TextEditingController();
  final chargesController = TextEditingController();
  final descriptionController = TextEditingController();
  final mobileController = TextEditingController();
  final alternateMobileController = TextEditingController();
  final whatsAppController = TextEditingController();
  final emailController = TextEditingController();
  final startController = TextEditingController();
  final endController = TextEditingController();
  final instagramController = TextEditingController();
  final facebookController = TextEditingController();
  final youtubeController = TextEditingController();
  final aadhaarController = TextEditingController();
  final bottomHeight = 20.h;
  late OverlayEntry entry;
  bool isFrom = false;



  // @override
  // void initState() {
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     final state = GoRouterState.of(context);
  //     final extra = state.extra as Map<String, dynamic>;
  //     final fromWhere = extra['fromRequest'] as bool;
  //     if (fromWhere == true) {
  //       final data = extra['spList'] as SpList;
  //       context.read<MyRoleBloc>().add(FetchMyRoleDataEvent(spList: data));
  //       isFrom = true;
  //     }
  //   });
  //   super.initState();
  // }
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final goState = GoRouterState.of(context);
      final extra = goState.extra as Map<String, dynamic>?;
      final fromWhere = extra?['fromRequest'] ?? false;
      if (fromWhere == true && extra?['spList'] != null) {
        final data = extra!['spList'] as SpList;
        context.read<MyRoleBloc>().add(FetchMyRoleDataEvent(spList: data),
        );
        isFrom = true;
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.labelMedium;
    return ScreenWrapper(
      backgroundColor: Colors.white,
      child: BlocListener<ImageUploadBloc, ImageUploadState>(
        listener: (context, imageState) {
          if (imageState is ImageUploadSuccess) {
            if (imageState.imageUploadType == ImageUploadType.profile) {
              context.read<MyRoleBloc>().add(
                FormUpdateEvent(profileImage: imageState.imagePath),
              );
            } else if (imageState.imageUploadType == ImageUploadType.work) {
              context.read<MyRoleBloc>().add(
                AddWorkImage(imageState.imagePath),
              );
            } else if (imageState.imageUploadType ==
                ImageUploadType.testimonial) {
              context.read<MyRoleBloc>().add(
                AddTestimonialImage(imageState.imagePath),
              );
            }else if(imageState.imageUploadType == ImageUploadType.aadhaar){
              context.read<MyRoleBloc>().add(
                FormUpdateEvent(aadhaarUrl: imageState.imagePath),
              );
            }
          } else if (imageState is ImageUploadFailure) {
            ToastUtils.showErrorToast(message: imageState.error);
          }
        },
        child: BlocListener<MyRoleBloc, MyRoleState>(
          listener: (context, state) async {
            if (state.errorMessage != null) {
              ToastUtils.showErrorToast(message: "A request with the same service category already exists and is not declined.");
            }
            await confetti_helper.loadLibrary();
            if (state.isSubmit == false && state.createSuccessfully == true) {
              if (context.mounted) {
                FocusScope.of(context).unfocus();
              }
              WidgetsBinding.instance.addPostFrameCallback((_) {
                entry = confetti_helper.ConfettiBaseScreen.showRewardDialog(
                  context: context,
                  screen: SuperbConfetti(
                    jobId: state.uniqueId,
                    onClose: () {
                      if(isFrom){
                        context.pop();
                      }else{
                        context.pushReplacement(AppRoutes.myRequest);
                      }
                      entry.remove();
                    },
                  ),
                );
              });
            } /*else if(state.isSubmit == false && state.createSuccessfully == false){
                      ToastUtils.showErrorToast();
                    }*/
          },
          child: BlocBuilder<MyRoleBloc, MyRoleState>(
            builder: (context, state) {
              final status = RequestStatusExtension.fromString(
                state.status ?? '',
              );
              if (state.isLoading == true) {
                return const Center(child: CircularProgressIndicator());
                // MyRoleShimmer();
              }
              experienceController.text = state.experience ?? '';
              chargesController.text = state.charges ?? '';
              descriptionController.text = state.description ?? '';
              mobileController.text = state.mobileNumber ?? '';
              alternateMobileController.text =
                  state.alternateMobileNumber ?? '';
              whatsAppController.text = state.whatsAppNumber ?? '';
              emailController.text = state.emailId ?? '';
              startController.text = state.startTime ?? '';
              endController.text = state.endTime ?? '';
              instagramController.text = state.instagramUrl ?? '';
              facebookController.text = state.facebookUrl ?? '';
              youtubeController.text = state.youtubeUrl ?? '';
              fullNameController.text = state.fullName ?? '';
              aadhaarController.text = state.aadhaarNumber ?? '';
              return GestureDetector(
                onTap: () => FocusScope.of(context).unfocus(),
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          top: 10.h,
                          left: 14.w,
                          right: 14.w,
                          bottom: 10.h,
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () => context.pop(),
                              icon: const Icon(Icons.arrow_back),
                            ),
                            Text(
                              'My Role',
                              style: Theme.of(
                                context,
                              ).textTheme.labelSmall?.copyWith(
                                color: AppTheme.textBlack,
                                fontWeight: FontWeight.w500,
                                fontSize: 13.sp,
                              ),
                            ),
                            const Spacer(),
                            (state.status?.isNotEmpty == true ||
                                state.status != null)
                                ? Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.5.w,
                                vertical: 4.5.h,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                color: status.bgColor,
                              ),
                              child: Text(
                                getStatusText(state.status ?? ''),
                                style: textTheme?.copyWith(
                                  fontSize: 10.sp,
                                  color: status.textColor,
                                ),
                              ),
                            )
                                : const SizedBox.shrink(),
                          ],
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          physics: const ClampingScrollPhysics(),
                          child: Column(
                            children: [
                              _circleAvatarWidget(state, textTheme),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 23.5.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _nameTextField(textTheme, state),
                                    _customDropDown(state),
                                    _experienceTextField(state),
                                    _preferableWorkAreaWidget(state),
                                    _chargesTextField(state),
                                    _descriptionTextField(state),
                                    _aadhaarCardWidget(textTheme, state),
                                    _contactDetailWidget(textTheme, state),
                                    _alternateMobileNumber(state),
                                    _whatsAppNumber(state),
                                    _emailTextField(state),
                                    _availableWeekDayWidget(textTheme, state),
                                    _startTextField(state),
                                    _endTextField(state),
                                    _socialLabelWidget(textTheme),
                                    _instagramTextField(state),
                                    _facebookTextField(state),
                                    _youtubeTextField(state),
                                    Row(
                                      children: [
                                        Text(
                                          'Work or working photos',
                                          style: textTheme?.copyWith(
                                            fontSize: 14.sp,
                                            color: AppTheme.textPrimaryColor,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(width: 3.w),
                                        Text(
                                          '(max 6)',
                                          style: textTheme?.copyWith(
                                            fontSize: 12.sp,
                                            color: AppTheme.greyText,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 6.h),
                                    DottedImageUploadContainer(
                                      onTap: () {
                                        if (state.isEditable == true) {
                                          if((state.storeImages?.length ?? 0) < 6){
                                            showUploadBottomSheet(
                                              imageType: ImageUploadType.work,
                                            );
                                          }else{
                                            ToastUtils.showErrorToast(message: 'You have exceed your working photos limit');
                                          }

                                        }
                                      },
                                    ),
                                    (state.storeImages?.isNotEmpty == true)
                                        ? ImageGridView(
                                      images: state.storeImages ?? [],
                                    )
                                        : const SizedBox.shrink(),
                                    SizedBox(height: bottomHeight),
                                    Row(
                                      children: [
                                        Text(
                                          'Add Testimonial',
                                          style: textTheme?.copyWith(
                                            fontSize: 14.sp,
                                            color: AppTheme.textPrimaryColor,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(width: 3.w),
                                        Text(
                                          '(max 10)',
                                          style: textTheme?.copyWith(
                                            fontSize: 12.sp,
                                            color: AppTheme.greyText,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 6.h),
                                    DottedImageUploadContainer(
                                      onTap: () {
                                        if (state.isEditable == true) {
                                          if((state.testimonial?.length ?? 0) <10){
                                            showUploadBottomSheet(
                                              imageType: ImageUploadType.testimonial,
                                            );
                                          }else{
                                            ToastUtils.showErrorToast(message: 'You have exceed your testimonial photos limit');
                                          }

                                        }
                                      },
                                    ),
                                    (state.testimonial?.isNotEmpty == true)
                                        ? ImageGridView(
                                      images: state.testimonial ?? [],
                                    )
                                        : const SizedBox.shrink(),
                                    SizedBox(height: 12.h),
                                    (state.isEditable == false)
                                        ? const SizedBox.shrink()
                                        : SizedBox(
                                      width: double.infinity,
                                      child: OutlinedButton(
                                        style: Theme.of(
                                          context,
                                        ).outlinedButtonTheme.style?.copyWith(
                                          side: WidgetStateProperty.resolveWith<
                                              BorderSide
                                          >((Set<WidgetState> states) {
                                            if (states.contains(
                                              WidgetState.disabled,
                                            )) {
                                              return const BorderSide(
                                                color: Colors.grey,
                                              );
                                            }
                                            return const BorderSide(
                                              color: AppTheme.primaryColor,
                                            );
                                          }),
                                        ),
                                        onPressed:
                                        state.isFormValid == true
                                            ? () {
                                          context.read<MyRoleBloc>().add(
                                            CreateServiceProviderEvent(),
                                          );
                                        }
                                            : null,
                                        child:
                                        (state.isSubmit == true)
                                            ? SizedBox(
                                          height: 20.h,
                                          width: 20.w,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2.w,
                                            valueColor:
                                            const AlwaysStoppedAnimation<Color>(AppTheme.primaryColor,
                                            ),
                                          ),
                                        )
                                            : const Text(
                                          'Send for Approval',
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 12.h),
                                  ],
                                ),
                              ),
                              const NeedHelpCard(),
                              SizedBox(height: 10.h),
                              const AppFooter(),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _experienceTextField(MyRoleState state) => Column(
    children: [
      TextFormField(
        readOnly: !(state.isEditable ?? false),
        enabled: (state.isEditable ?? false),
        controller: experienceController,
        decoration: const InputDecoration(
          labelText: 'Total Experience',
          hintText: 'Enter Experience',
        ),
        inputFormatters: [
          FilteringTextInputFormatter.allow(
            RegExp(r'^(?:[1-9]|[1-4][0-9]|50)?$'),
          ),
        ],
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.done,
        onChanged: (value) {
          context.read<MyRoleBloc>().add(FormUpdateEvent(experience: value));
        },
      ),
      SizedBox(height: bottomHeight),
    ],
  );

  Widget _preferableWorkAreaWidget(MyRoleState state) => Column(
    children: [
      MultiSelectInput(
        isEnabled: state.isEditable,
        labelText: 'Preferable Work Area *',
        hintText: 'Select Preferable Work Area',
        options: state.preferableWorkArea ?? [],
        selectedValues: state.workArea ?? [],
        onSelectionChanged: (List<String> value) {
          context.read<MyRoleBloc>().add(AddWorkArea(workArea: value));
        },
        errorText: state.preferableWorkAreaError,
      ),
      SizedBox(height: bottomHeight),
    ],
  );

  Widget _customDropDown(MyRoleState state) {
    final categoryList = state.category ?? [];
    return Column(
      children: [
        SearchableSingleSelectInput(
          items: state.category?.map((e) => e.name ?? '').toList() ?? [],
          isEnabled: state.isEditable,
          onChanged: (value) {
            final selectedCategory = categoryList.firstWhere(
                  (element) => element.name == value,
              orElse: () => SPCategoryModel(id: '', name: '', logo: ''),
            );
            context.read<MyRoleBloc>().add(
              FormUpdateEvent(
                serviceCategory: value,
                categoryId: selectedCategory.id,
              ),
            );
          },
          selectedValue: state.serviceCategory,
          labelText: 'Service Category *',
          hintText: 'Select Service Category',
          errorText: state.categoryError,
        ),
        SizedBox(height: bottomHeight),
      ],
    );
  }

  Widget _circleAvatarWidget(MyRoleState state, TextStyle? textTheme) => GestureDetector(
    onTap: () => (state.isEditable == true) ?showUploadBottomSheet(imageType: ImageUploadType.profile):null,
    child: Column(
      children: [
        SizedBox(height: 30.h),
        (state.profileImage?.isNotEmpty == true || state.profileImage != null)
            ? Stack(
          children: [
            CustomNetworkImage(
              height: 120.h,
              width: 120.w,
              imageUrl: '${ApiConstants.s3BucketPathWithoutSlash}${state.profileImage}',
              isCircular: true,
            ),
            Positioned(
              bottom: 10.h,
              right: 4.w,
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
                  style: textTheme?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppTheme.color7D7D7D,
                  ),
                ),
              ],
            ),
          ),
        ),
        if(state.profilePictureError != null)
          Text(state.profilePictureError!,style: TextStyle(color: Colors.red,fontSize: 12.sp),),
        SizedBox(height: 40.h),
      ],
    ),
  );

  Widget _nameTextField(TextStyle? textTheme, MyRoleState state) {
    final isEnable = state.isNameEnable ?? false;
    return Column(
      children: [
        TextFormField(
          controller: fullNameController,
          enabled: isEnable,
          readOnly: !isEnable,
          decoration: InputDecoration(
            floatingLabelBehavior: FloatingLabelBehavior.always,
            labelText: 'Full Name *',
            hintText: 'Enter Name Here',
            errorText: state.fullNameError,
            floatingLabelStyle: textTheme?.copyWith(
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: const Color(0XFF7D7D7D),
            ),
            fillColor:
            !isEnable
                ? const Color(0xFF919EAB).withAlpha(50)
                : Colors.transparent,
          ),
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.done,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
          ],
          onChanged: (value) {
            context.read<MyRoleBloc>().add(FormUpdateEvent(fullName: value));
          },
        ),
        SizedBox(height: bottomHeight),
      ],
    );
  }

  Widget _chargesTextField(MyRoleState state) => Column(
    children: [
      TextFormField(
        readOnly: !(state.isEditable ?? false),
        enabled: (state.isEditable ?? false),
        controller: chargesController,
        maxLength: 5,
        decoration: const InputDecoration(
          labelText: 'Charges Start from (₹)',
          hintText: 'Enter Budget',
          counterText: '',
        ),
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.none,
        onChanged: (value) {
          context.read<MyRoleBloc>().add(FormUpdateEvent(charges: value));
        },
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          TextInputFormatter.withFunction((oldValue, newValue) {
            final text = newValue.text;
            if ((text.startsWith('0') && text.length > 1) || text == '0') {
              return oldValue;
            }

            return newValue;
          }),
        ],
      ),
      SizedBox(height: bottomHeight),
    ],
  );

  Widget _descriptionTextField(MyRoleState state) => Column(
    children: [
      TextFormField(
        readOnly: !(state.isEditable ?? false),
        enabled: (state.isEditable ?? false),
        maxLines: null,
        controller: descriptionController,
        decoration: InputDecoration(
            labelText: 'Description',
            hintText: 'Enter Description',
            errorText: state.descriptionError
        ),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          fontSize: 14.sp,

          fontWeight: FontWeight.w500,
        ),
        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.done,
        onChanged: (value) {
          context.read<MyRoleBloc>().add(FormUpdateEvent(description: value));
        },
      ),
      SizedBox(height: bottomHeight),
    ],
  );

  Widget _aadhaarCardWidget(TextStyle? textTheme, MyRoleState state) {
    final isEnable = state.isEditable ?? false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: aadhaarController,
          enabled: isEnable,
          readOnly: !isEnable,
          decoration: InputDecoration(
            floatingLabelBehavior: FloatingLabelBehavior.always,
            labelText: 'Aadhaar Number *',
            hintText: 'Enter Aadhaar Here',
            errorText: state.aadhaarError,
            counterText: '',
            fillColor:
            !isEnable
                ? const Color(0xFF919EAB).withAlpha(50)
                : Colors.transparent,
          ),
          maxLength: 12,
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          textInputAction: TextInputAction.done,
          onChanged: (value) {
            context.read<MyRoleBloc>().add(
              FormUpdateEvent(aadhaarNumber: value),
            );
          },
        ),
        SizedBox(height: 6.h),
        isEnable &&
            (state.aadhaarUrl?.isEmpty == true || state.aadhaarUrl == null)
            ? TextButton(
          style: TextButton.styleFrom(padding: EdgeInsets.zero),
          onPressed: () => showUploadBottomSheet(imageType: ImageUploadType.aadhaar),
          child: const Row(
            children: [Icon(Icons.add), Text('Add Copy of Aadhaar')],
          ),
        )
            : Column(
          children: [
            Container(
              height: 54.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: AppTheme.colorF4F6F8,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.r),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        if(state.aadhaarNumber?.isNotEmpty == true && state.aadhaarNumber != null){
                          Clipboard.setData(ClipboardData(text: state.aadhaarNumber ?? ''));
                        }
                      },
                      child: Row(
                        children: [
                          const Icon(
                            Icons.attach_file,
                            color: AppTheme.color637381,
                            size: 20,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            'Copy of Aadhaar',
                            style: textTheme?.copyWith(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: (){
                        showDialog(context: context, builder: (context)=> ImagePreviewDialog(imageUrl:state.aadhaarUrl ?? ''));
                      },
                      child: Row(
                        children: [
                          Image.asset(
                            AppIcons.eye,
                            height: 20.h,
                            width: 20.w,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            'Preview',
                            style: textTheme?.copyWith(
                              color: AppTheme.color1C252E,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: bottomHeight),
          ],
        ),
      ],
    );
  }

  Widget _contactDetailWidget(TextStyle? textTheme, MyRoleState state) {
    final isEnable = state.isPhoneEnable ?? false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contact Details',
          style: textTheme?.copyWith(
            fontSize: 14.sp,
            color: AppTheme.textPrimaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 14.h),
        TextFormField(
          enabled: isEnable,
          readOnly: !isEnable,
          controller: mobileController,
          decoration: InputDecoration(
              labelText: 'Mobile Number *',
              hintText: 'Enter Mobile Number',
              counterText: '',
              errorText: state.mobileNumberError
          ),
          inputFormatters: [FilteringTextInputFormatter.digitsOnly,
            TextInputFormatter.withFunction((oldValue, newValue) {
              final text = newValue.text;

              if (text.isEmpty) {
                return newValue;
              }

              // First digit must be between 6 and 9
              if (text.length == 1 && !RegExp(r'^[6-9]$').hasMatch(text)) {
                return oldValue; // reject the input
              }

              return newValue;
            }),],
          maxLength: 10,

          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          onChanged: (value) {
            context.read<MyRoleBloc>().add(
              FormUpdateEvent(mobileNumber: value),
            );
          },
        ),
        SizedBox(height: bottomHeight),
      ],
    );
  }

  Widget _alternateMobileNumber(MyRoleState state) => Column(
    children: [
      TextFormField(
        readOnly: !(state.isEditable ?? false),
        enabled: (state.isEditable ?? false),
        controller: alternateMobileController,
        decoration: InputDecoration(
            labelText: 'Alternate Mobile Number',
            hintText: 'Enter Alternate Mobile Number',
            counterText: '',
            errorText: state.alternateMobileError
        ),
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          TextInputFormatter.withFunction((oldValue, newValue) {
            final text = newValue.text;

            if (text.isEmpty) {
              return newValue;
            }

            // First digit must be between 6 and 9
            if (text.length == 1 && !RegExp(r'^[6-9]$').hasMatch(text)) {
              return oldValue; // reject the input
            }

            return newValue;
          }),
        ],
        maxLength: 10,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.done,
        onChanged: (value) {
          context.read<MyRoleBloc>().add(
            FormUpdateEvent(alternateMobileNumber: value),
          );
        },
      ),
      SizedBox(height: bottomHeight),
    ],
  );

  Widget _whatsAppNumber(MyRoleState state) => Column(
    children: [
      TextFormField(
        readOnly: !(state.isEditable ?? false),
        enabled: (state.isEditable ?? false),
        controller: whatsAppController,
        decoration: InputDecoration(
            labelText: 'WhatsApp Number',
            hintText: 'Enter WhatsApp Number',
            counterText: '',
            errorText: state.whatsappError
        ),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          fontSize: 14.sp,

          fontWeight: FontWeight.w500,
        ),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly,
          TextInputFormatter.withFunction((oldValue, newValue) {
            final text = newValue.text;
            if (text.isEmpty) {
              return newValue;
            }

            // First digit must be between 6 and 9
            if (text.length == 1 && !RegExp(r'^[6-9]$').hasMatch(text)) {
              return oldValue; // reject the input
            }

            return newValue;
          }),],
        maxLength: 10,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.done,
        onChanged: (value) {
          context.read<MyRoleBloc>().add(
            FormUpdateEvent(whatsAppNumber: value),
          );
        },
      ),
      SizedBox(height: bottomHeight),
    ],
  );

  Widget _emailTextField(MyRoleState state) => Column(
    children: [
      TextFormField(
        readOnly: !(state.isEditable ?? false),
        enabled: (state.isEditable ?? false),
        controller: emailController,
        decoration: InputDecoration(
            labelText: 'Email ID *',
            hintText: 'Enter Email ID',
            errorText: state.emailError
        ),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
        keyboardType: TextInputType.emailAddress,
        textInputAction: TextInputAction.done,
        onChanged: (value) {
          context.read<MyRoleBloc>().add(FormUpdateEvent(emailId: value));
        },
      ),
      SizedBox(height: bottomHeight),
    ],
  );

  Widget _availableWeekDayWidget(TextStyle? textTheme, MyRoleState state) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Opens on*',
        style: textTheme?.copyWith(
          fontSize: 14.sp,
          color: AppTheme.textPrimaryColor,
          fontWeight: FontWeight.w600,
        ),
      ),
      SizedBox(height: 14.h),
      WeekDayCheckboxSelector(
        selectedDays: state.selectedDays ?? {},
        isEnabled: state.isEditable ?? false,
        onDayToggle: (String day, bool isSelected) {
          context.read<MyRoleBloc>().add(
            ToggleDaysEvent(day: day, isSelected: isSelected),
          );
        },
      ),
      SizedBox(height: bottomHeight),
    ],
  );

  Widget _startTextField(MyRoleState state) => Column(
    children: [
      TextFormField(
        readOnly: !(state.isEditable ?? false),
        enabled: (state.isEditable ?? false),
        onTap: () {
          pickTime(
            context: context,
            onTimePicked: (time) {
              context.read<MyRoleBloc>().add(
                FormUpdateEvent(startTime: time),
              );
            },
            use24HourFormat: true,
          );
        },
        controller: startController,
        decoration: InputDecoration(
          labelText: 'Starts Time',
          hintText: 'Enter Starts Time',
          errorText: state.startTimeError,
          suffixIcon: Image.asset(
            AppIcons.calendarGrey,
            width: 24.w,
            height: 24.h,
          ),
        ),

        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.done,
        onChanged: (value) {
          context.read<MyRoleBloc>().add(FormUpdateEvent(startTime: value));
        },
      ),
      SizedBox(height: bottomHeight),
    ],
  );

  Widget _endTextField(MyRoleState state) => Column(
    children: [
      TextFormField(
        enabled: (state.isEditable ?? false),
        onTap: () {
          pickTime(
            use24HourFormat: true,
            context: context,
            onTimePicked: (time) {
              context.read<MyRoleBloc>().add(FormUpdateEvent(endTime: time));
            },
          );
        },
        controller: endController,
        readOnly: true,
        decoration: InputDecoration(
          labelText: 'End Time',
          hintText: 'Enter End Time',
          errorText: state.closeTimeError,
          suffixIcon: Image.asset(
            AppIcons.calendarGrey,
            width: 24.w,
            height: 24.h,
          ),
        ),

        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.done,
        onChanged: (value) {
          context.read<MyRoleBloc>().add(FormUpdateEvent(endTime: value));
        },
      ),
      SizedBox(height: bottomHeight),
    ],
  );

  Widget _socialLabelWidget(TextStyle? textTheme) => Column(
    children: [
      Text(
        'Social Profiles',
        style: textTheme?.copyWith(
          fontSize: 14.sp,
          color: AppTheme.textPrimaryColor,
          fontWeight: FontWeight.w600,
        ),
      ),
      SizedBox(height: 6.h),
    ],
  );

  Widget _instagramTextField(MyRoleState state) => Column(
    children: [
      TextFormField(
        readOnly: !(state.isEditable ?? false),
        enabled: (state.isEditable ?? false),
        controller: instagramController,
        decoration: const InputDecoration(
          labelText: 'Instagram',
          hintText: 'Enter Instagram Url',
        ),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          fontSize: 14.sp,

          fontWeight: FontWeight.w500,
        ),
        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.done,
        onChanged: (value) {
          context.read<MyRoleBloc>().add(
            FormUpdateEvent(instagramUrl: value),
          );
        },
      ),
      SizedBox(height: bottomHeight),
    ],
  );

  Widget _facebookTextField(MyRoleState state) => Column(
    children: [
      TextFormField(
        readOnly: !(state.isEditable ?? false),
        enabled: (state.isEditable ?? false),
        controller: facebookController,
        decoration: const InputDecoration(
          labelText: 'Facebook',
          hintText: 'Enter Facebook Url',
        ),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          fontSize: 14.sp,

          fontWeight: FontWeight.w500,
        ),
        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.done,
        onChanged: (value) {
          context.read<MyRoleBloc>().add(FormUpdateEvent(facebookUrl: value));
        },
      ),
      SizedBox(height: bottomHeight),
    ],
  );

  Widget _youtubeTextField(MyRoleState state) => Column(
    children: [
      TextFormField(
        readOnly: !(state.isEditable ?? false),
        enabled: (state.isEditable ?? false),
        controller: youtubeController,
        decoration: const InputDecoration(
          labelText: 'Youtube',
          hintText: 'Enter Youtube Url',
        ),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          fontSize: 14.sp,

          fontWeight: FontWeight.w500,
        ),
        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.done,
        onChanged: (value) {
          context.read<MyRoleBloc>().add(FormUpdateEvent(youtubeUrl: value));
        },
      ),
      SizedBox(height: bottomHeight),
    ],
  );

  Future showUploadBottomSheet({required ImageUploadType imageType}) => showModalBottomSheet(
    context: context,
    builder:
        (_) => BlocProvider.value(
      value: context.read<ImageUploadBloc>(),
      child: ImagePickerBottomSheet(
        imageType: imageType,
        s3BucketPath: Constant.spCustomerS3Bucket,
      ),
    ),
  );
}
