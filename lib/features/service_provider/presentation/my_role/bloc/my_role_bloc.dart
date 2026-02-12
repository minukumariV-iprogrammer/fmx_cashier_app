import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/shared_preference_keys.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../../core/validators/validators.dart';
import '../../../../home/domain/entities/service_category.dart';
import '../../../../home/domain/usecases/get_service_category.dart';
import '../../../data/models/my_role_request_model.dart';
import '../../../data/models/sp_category_model.dart';
import '../../../domain/entities/service_provider_enitity.dart';
import '../../../domain/usecase/create_service_provider.dart';
import '../../../domain/usecase/get_work_area.dart';

part 'my_role_event.dart';
part 'my_role_state.dart';

class MyRoleBloc extends Bloc<MyRoleEvent, MyRoleState> {
  final CreateServiceProvider createServiceProvider;
  final FetchWorkArea fetchWorkArea;
  final GetServiceCategory getServiceCategory;

  MyRoleBloc({
    required this.createServiceProvider,
    required this.fetchWorkArea,
    required this.getServiceCategory,
  }) : super(
         const MyRoleState(
           selectedDays: {
             "Sun": false,
             "Mon": false,
             "Tue": false,
             "Wed": false,
             "Thu": false,
             "Fri": false,
             "Sat": false,
           },
         ),
       ) {
    on<FormUpdateEvent>(_onFormUpdateEvent);
    on<ToggleDaysEvent>(_onToggleCheckboxEvent);
    on<FetchMyRoleDataEvent>(_onFetchMyRoleDataEvent);
    on<AddWorkArea>(_onAddWorkArea);
    on<CreateServiceProviderEvent>(_onCreateServiceProvider);
    on<FetchPreferableWorkArea>(_onFetchWorkArea);
    on<GetDataFromSecureStorage>(_onGetDataFromSecureStorage);
    on<AddWorkImage>(_onAddWorkImage);
    on<AddTestimonialImage>(_onAddTestimonialImage);
    on<ResetForm>((event, emit) {
      emit(state.copyWith(errorMessage: ""));
    },);
    //add(FetchServiceCategory());
    add(FetchPreferableWorkArea());
    add(GetDataFromSecureStorage());
  }

  void _onFormUpdateEvent(FormUpdateEvent event, Emitter<MyRoleState> emit) {
    final updatedState = state.copyWith(
      serviceCategory: event.serviceCategory ?? state.serviceCategory,
      mobileNumber: event.mobileNumber ?? state.mobileNumber,
      emailId: event.emailId ?? state.emailId,
      startTime: event.startTime,
      endTime: event.endTime,
      instagramUrl: event.instagramUrl,
      facebookUrl: event.facebookUrl,
      youtubeUrl: event.youtubeUrl,
      alternateMobileNumber: event.alternateMobileNumber,
      whatsAppNumber: event.whatsAppNumber,
      description: event.description,
      charges: event.charges,
      experience: event.experience,
      fullName: event.fullName,
      aadhaarNumber: event.aadhaarNumber,
      categoryId: event.categoryId,
      profileImage: event.profileImage,
      testimonial: event.testimonial,
      storeImages: event.storeImages,
      aadhaarUrl: event.aadhaarUrl ?? state.aadhaarUrl
    );


    final alternateMobileError = (updatedState.alternateMobileNumber?.isEmpty ?? true)
        ? null
        : updatedState.alternateMobileNumber == updatedState.mobileNumber
        ? 'Alternate number must be different from Mobile Number'
        : Validators.validatePhoneNumber(updatedState.alternateMobileNumber) == null
        ? null
        : 'Please enter a valid Alternate number';


    final mobileNumberError = (updatedState.mobileNumber?.isNotEmpty ?? true)
        ? null
        : Validators.validatePhoneNumber(updatedState.mobileNumber) ?? 'Please enter a valid mobile number';

    final whatsAppNumberError = (updatedState.whatsAppNumber?.isEmpty ?? true)
        ? null
        : Validators.validatePhoneNumber(updatedState.whatsAppNumber)== null
        ? null
        : 'Please enter a valid WhatsApp number';


    final fullNameError = (updatedState.fullName?.isNotEmpty == true && updatedState.fullName != null)?null : 'Please Enter Name';


    final aadhaarError =
        Validators.isValidAadhaar(updatedState.aadhaarNumber ?? '')
            ? null
            : 'Please enter valid aadhaar number';

    final startTimeError =
        (updatedState.startTime != null &&
                updatedState.startTime?.isNotEmpty == true)
            ? null
            : 'Please Select start time';

    final closeTimeError =
        (updatedState.endTime != null &&
                updatedState.endTime?.isNotEmpty == true)
            ? null
            : 'Please Select end time';

    final descriptionError =
        (updatedState.description != null &&
                updatedState.description?.isNotEmpty == true)
            ? null
            : 'Please enter description';

    final categoryError =
        (updatedState.serviceCategory != null &&
                updatedState.serviceCategory?.isNotEmpty == true)
            ? null
            : 'Please select service category';

    final preferableWorkAreaError =
        (updatedState.workArea?.isNotEmpty == true &&
                updatedState.workArea != null)
            ? null
            : 'Please select work area';

    final profileError = (updatedState.profileImage != null && updatedState.profileImage?.isNotEmpty == true)?null:'Please upload profile image';

    final isValid = _isFormValid(
      updatedState.serviceCategory,
      updatedState.mobileNumber,
      // updatedState.emailId,
      updatedState.aadhaarNumber,
      updatedState.alternateMobileNumber,
      updatedState.whatsAppNumber,
      updatedState.workArea,
      updatedState.description,
      updatedState.startTime,
      updatedState.endTime,
      updatedState.profileImage,
    );
    emit(
      updatedState.copyWith(
        isFormValid: isValid,
        // emailError: emailError,
        alternateMobileError: alternateMobileError,
        mobileNumberError: mobileNumberError,
        whatsappError: whatsAppNumberError,
        startTimeError: startTimeError,
        closeTimeError: closeTimeError,
        descriptionError: descriptionError,
        categoryError: categoryError,
        aadhaarError: aadhaarError,
        preferableWorkAreaError: preferableWorkAreaError,
        fullNameError: fullNameError,
        profilePictureError: profileError,
      ),
    );
  }

  bool _isFormValid(
    String? serviceCategory,
    String? mobileNumber,
    // String? email,
    String? aadhaarNumber,
    String? alternateNumber,
    String? whatsappNumber,
    List<String>? preferableWorkArea,
    String? description,
    String? startTime,
    String? endTime,
    String? profileImage,
  ) {
    final isServiceCategoryValid = serviceCategory?.isNotEmpty == true;
    // final isEmailValid = Validators.isValidEmail(email ?? '');
    final isMobileValid = Validators.validatePhoneNumber(mobileNumber) == null;
    final isAadhaarValid = Validators.isValidAadhaar(aadhaarNumber ?? '');
    final isStartTime = (startTime != null && startTime.isNotEmpty);
    final isCloseTime = (endTime != null && endTime.isNotEmpty);
    final isDescription = (description != null && description.isNotEmpty);
    final isWorkArea = (preferableWorkArea != null && preferableWorkArea.isNotEmpty);
    final isProfilePicture = (profileImage != null && profileImage.isNotEmpty);


    final isAlternateValid =
        (alternateNumber == null || alternateNumber.isEmpty) ||
        Validators.validatePhoneNumber(alternateNumber) == null;
    final isWhatsappNumberValid =
        (whatsappNumber == null || whatsappNumber.isEmpty) ||
        Validators.validatePhoneNumber(whatsappNumber) == null;
    return isServiceCategoryValid &&
        isMobileValid &&
        // isEmailValid &&
        isAadhaarValid &&
        isAlternateValid &&
        isWhatsappNumberValid &&
        isStartTime &&
        isCloseTime &&
        isDescription &&
        isWorkArea &&
        isProfilePicture;
  }

  void _onToggleCheckboxEvent(
    ToggleDaysEvent event,
    Emitter<MyRoleState> emit,
  ) {
    final updateDays = Map<String, bool>.from(state.selectedDays ?? {});
    updateDays[event.day ?? ''] = event.isSelected ?? false;
    emit(state.copyWith(selectedDays: updateDays));
  }


  void _onFetchMyRoleDataEvent(
    FetchMyRoleDataEvent event,
    Emitter<MyRoleState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    var isFormValid = false;
    var isEditable = false;
    if (event.spList != null) {
      if (event.spList?.status?.toLowerCase() == 'active' || event.spList?.status?.toLowerCase() == 'declined' || event.spList?.status?.toLowerCase() == 'inactive') {
        isEditable = false;
      } else {
        isEditable = true;
      }
      final data = event.spList;
      final updatedDays = {
        for (final day in state.selectedDays!.keys)
          day: event.spList?.openDays?.contains(day) ?? false,
      };
      emit(
        state.copyWith(
          serviceCategory: data?.category.name,
          experience: data?.experience.toString(),
          emailId: data?.email,
          youtubeUrl: data?.youtube,
          endTime: data?.closingTime,
          startTime: data?.openingTime,
          charges: data?.budget,
          whatsAppNumber: data?.whatsApp,
          alternateMobileNumber: data?.alternateNumber,
          facebookUrl: data?.facebook,
          description: data?.specialization,
          instagramUrl: data?.instagram,
          profileImage: data?.imageUrl,
          aadhaarNumber: data?.aadhaarNumber ?? '',
          status: data?.status,
          workArea: data?.preferableWorkAddress,
          isEditable: isEditable,
          selectedDays: updatedDays,
          aadhaarUrl: data?.aadhaarUrl ?? '',
          categoryId: data?.category.id,
          id: data?.id,
        ),
      );
      isFormValid = _isFormValid(
        state.serviceCategory,
        state.mobileNumber,
        // state.emailId,
        state.aadhaarNumber,
        state.alternateMobileNumber,
        state.whatsAppNumber,
        state.workArea,
        state.description,
        state.startTime,
        state.endTime,
        state.profileImage

      );
    }
    emit(state.copyWith(isLoading: false, isFormValid: isFormValid));
  }

  void _onAddWorkArea(AddWorkArea event, Emitter<MyRoleState> emit) {
    emit(state.copyWith(workArea: event.workArea));
  }

  void _onCreateServiceProvider(
    CreateServiceProviderEvent event,
    Emitter<MyRoleState> emit,
  ) async {
    String? emailError;
    if (state.emailId?.isNotEmpty == true && state.emailId != null) {
      emailError = Validators.isValidEmail(state.emailId ?? '')
          ? null
          : 'Please enter a valid email';// never reached if error is not null
    }else{
      emailError = "Please enter a valid email";
    }
    emit(state.copyWith(emailError: emailError));
    if(emailError == null){
      emit(state.copyWith(isSubmit: true));
      final selectedDayList =
      state.selectedDays!.entries
          .where((entry) => entry.value)
          .map((entry) => entry.key)
          .toList();
      final requestModel = MyRoleRequestModel(
        aadhaarNumber: state.aadhaarNumber,
        fullName: state.fullName,
        description: state.description,
        email: state.emailId,
        openingTime: state.startTime,
        closingTime: state.endTime,
        chargesStartFrom: state.charges,
        phone: state.mobileNumber,
        preferableWorkAddress: state.workArea,
        secondaryMobileNumber: state.alternateMobileNumber,
        totalExperience: int.tryParse(state.experience?.toString() ?? '') ?? 0,
        serviceCategoryId: state.categoryId,
        facebook: state.facebookUrl,
        instagram: state.instagramUrl,
        youtube: state.youtubeUrl,
        whatsappNo: state.whatsAppNumber,
        openDays: selectedDayList,
        icon: state.profileImage,
        aadhaarUrl: state.aadhaarUrl,
        storeImages: state.storeImages,
        testimonial: state.testimonial,
      );
      final response = await createServiceProvider(state.id ??'',requestModel);
      response.fold(
            (failure) {
          emit(
            state.copyWith(
              isSubmit: false,
              createSuccessfully: false,
              errorMessage: failure.message,
            ),
          );
        },
            (success) {
          emit(state.copyWith(isSubmit: false, createSuccessfully: true,uniqueId: success));
        },
      );
    }
  }

  void _onFetchWorkArea(
    FetchPreferableWorkArea event,
    Emitter<MyRoleState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    final response = await fetchWorkArea();
    response.fold(
      (failure) {
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
      },
      (success) {
        final preferableWorkArea =
            success.map((e) => e.addressLine ?? '').toList();
        emit(
          state.copyWith(
            isLoading: false,
            preferableWorkArea: preferableWorkArea,
          ),
        );
      },
    );
  }

  void _onGetDataFromSecureStorage(GetDataFromSecureStorage event,
      Emitter<MyRoleState> emit,) async {
    final readData = sl<ReadSecureDataUseCase>();
    final userName = await readData(key: SharedPreferenceKeys.userName);
    final phoneNumber = await readData(key: SharedPreferenceKeys.userPhone);
    final isNameEnable = (userName?.isEmpty == true) || userName == null;
    final isPhoneEnable = (phoneNumber?.isEmpty == true) || phoneNumber == null;
    final failureOrCategories = await getServiceCategory();
    failureOrCategories.fold(
            (failure) => {},
            (categories) => {
        emit(state.copyWith(
            fullName: userName,
            mobileNumber: phoneNumber,
            isNameEnable: isNameEnable,
            isPhoneEnable: isPhoneEnable,
            category: categories, )),
        add(FormUpdateEvent(fullName: userName, mobileNumber: phoneNumber))
    }
    );
  }

  void _onAddWorkImage(AddWorkImage event, Emitter<MyRoleState> emit) {
    final updatedStoreImages = List<String>.from(state.storeImages ?? []);
    updatedStoreImages.add(event.images ?? '');
    emit(state.copyWith(storeImages: updatedStoreImages));
  }

  void _onAddTestimonialImage(
    AddTestimonialImage event,
    Emitter<MyRoleState> emit,
  ) {
    final updatedTestimonialImages = List<String>.from(
      state.testimonial ?? [],
    );
    updatedTestimonialImages.add(event.images ?? '');
    emit(state.copyWith(testimonial: updatedTestimonialImages));
  }
}
