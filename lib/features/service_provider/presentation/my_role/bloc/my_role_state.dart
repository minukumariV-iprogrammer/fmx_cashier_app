part of 'my_role_bloc.dart';

class MyRoleState extends Equatable {
  final bool? isLoading;
  final bool? isFormValid;
  final String? serviceCategory;
  final List<String>? preferableWorkArea;
  final List<String>? workArea;
  final String? fullName;
  final String? profileImage;
  final String? charges;
  final String? experience;
  final String? description;
  final String? aadhaarNumber;
  final String? mobileNumber;
  final String? alternateMobileNumber;
  final String? whatsAppNumber;
  final String? emailId;
  final String? startTime;
  final String? endTime;
  final String? instagramUrl;
  final String? facebookUrl;
  final String? youtubeUrl;
  final Map<String, bool>? selectedDays;
  final List<ServiceCategory>? category;
  final String? status;
  final String? categoryId;
  final String? aadhaarUrl;
  final List<String>? storeImages;
  final bool? isEditable;
  final bool? isNameEnable;
  final bool? isPhoneEnable;
  final bool? createSuccessfully;
  final bool? isSubmit;
  final String? errorMessage;
  final List<String>? testimonial;
  final String? alternateMobileError;
  final String? mobileNumberError;
  final String? whatsappError;
  final String? categoryError;
  final String? descriptionError;
  final String? startTimeError;
  final String? closeTimeError;
  final String? emailError;
  final String? aadhaarError;
  final String? profilePictureError;
  final String? preferableWorkAreaError;
  final String? fullNameError;
  final String? id;
  final bool? fromMyRequest;
  final String? uniqueId;

  const MyRoleState({
    this.isLoading,
    this.isFormValid,
    this.serviceCategory,
    this.preferableWorkArea,
    this.workArea,
    this.fullName,
    this.profileImage,
    this.experience,
    this.charges,
    this.description,
    this.aadhaarNumber,
    this.mobileNumber,
    this.alternateMobileNumber,
    this.whatsAppNumber,
    this.emailId,
    this.startTime,
    this.endTime,
    this.instagramUrl,
    this.facebookUrl,
    this.youtubeUrl,
    this.selectedDays,
    this.category,
    this.status,
    this.categoryId,
    this.aadhaarUrl,
    this.storeImages,
    this.isEditable = true,
    this.isNameEnable,
    this.isPhoneEnable,
    this.createSuccessfully,
    this.isSubmit,
    this.errorMessage,
    this.testimonial,
    this.alternateMobileError,
    this.mobileNumberError,
    this.whatsappError,
    this.categoryError,
    this.startTimeError,
    this.closeTimeError,
    this.descriptionError,
    this.emailError,
    this.aadhaarError,
    this.profilePictureError,
    this.preferableWorkAreaError,
    this.fullNameError,
    this.id,
    this.fromMyRequest,
    this.uniqueId
  });

  MyRoleState copyWith({
    bool? isLoading,
    bool? isFormValid,
    String? serviceCategory,
    List<String>? preferableWorkArea,
    List<String>? workArea,
    String? fullName,
    String? profileImage,
    String? charges,
    String? experience,
    String? description,
    String? aadhaarNumber,
    String? mobileNumber,
    String? alternateMobileNumber,
    String? whatsAppNumber,
    String? emailId,
    String? startTime,
    String? endTime,
    String? instagramUrl,
    String? facebookUrl,
    String? youtubeUrl,
    Map<String, bool>? selectedDays,
    List<SPCategoryModel>? category,
    String? status,
    String? categoryId,
    String? aadhaarUrl,
    List<String>? storeImages,
    bool? isEditable,
    bool? isNameEnable,
    bool? isPhoneEnable,
    bool? createSuccessfully,
    bool? isSubmit,
    String? errorMessage,
    List<String>? testimonial,
    String? alternateMobileError,
    String? mobileNumberError,
    String? whatsappError,
    String? categoryError,
    String? descriptionError,
    String? startTimeError,
    String? closeTimeError,
    String? emailError,
    String? aadhaarError,
    String? profilePictureError,
    String? preferableWorkAreaError,
    String? fullNameError,
    String? id,
    bool? fromMyRequest,
    String? uniqueId,
  }) => MyRoleState(
      isLoading: isLoading ?? this.isLoading,
      isFormValid: isFormValid ?? this.isFormValid,
      serviceCategory: serviceCategory ?? this.serviceCategory,
      preferableWorkArea: preferableWorkArea ?? this.preferableWorkArea,
      workArea: workArea ?? this.workArea,
      fullName: fullName ?? this.fullName,
      profileImage: profileImage ?? this.profileImage,
      charges: charges ?? this.charges,
      experience: experience ?? this.experience,
      description: description ?? this.description,
      aadhaarNumber: aadhaarNumber ?? this.aadhaarNumber,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      alternateMobileNumber:
          alternateMobileNumber ?? this.alternateMobileNumber,
      whatsAppNumber: whatsAppNumber ?? this.whatsAppNumber,
      emailId: emailId ?? this.emailId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      instagramUrl: instagramUrl ?? this.instagramUrl,
      facebookUrl: facebookUrl ?? this.facebookUrl,
      youtubeUrl: youtubeUrl ?? this.youtubeUrl,
      selectedDays: selectedDays ?? this.selectedDays,
      category: category ?? this.category,
      status: status ?? this.status,
      categoryId: categoryId ?? this.categoryId,
      aadhaarUrl: aadhaarUrl ?? this.aadhaarUrl,
      storeImages: storeImages ?? this.storeImages,
      isEditable: isEditable ?? this.isEditable,
      isNameEnable: isNameEnable ?? this.isNameEnable,
      isPhoneEnable: isPhoneEnable ?? this.isPhoneEnable,
      createSuccessfully: createSuccessfully ?? this.createSuccessfully,
      isSubmit: isSubmit ?? this.isSubmit,
      errorMessage: errorMessage,
      testimonial: testimonial ?? this.testimonial,
      alternateMobileError: alternateMobileError,
      mobileNumberError: mobileNumberError,
      whatsappError: whatsappError,
      categoryError: categoryError,
      descriptionError: descriptionError,
      startTimeError: startTimeError,
      closeTimeError: closeTimeError,
      emailError: emailError,
      aadhaarError: aadhaarError,
      profilePictureError: profilePictureError,
      preferableWorkAreaError: preferableWorkAreaError,
      fullNameError: fullNameError,
      id: id ?? this.id,
      fromMyRequest: fromMyRequest,
      uniqueId: uniqueId ?? this.uniqueId,
    );

  @override
  List<Object?> get props => [
    isLoading,
    isFormValid,
    serviceCategory,
    preferableWorkArea,
    workArea,
    experience,
    charges,
    description,
    aadhaarNumber,
    mobileNumber,
    alternateMobileNumber,
    whatsAppNumber,
    emailId,
    startTime,
    endTime,
    instagramUrl,
    facebookUrl,
    youtubeUrl,
    selectedDays,
    category,
    fullName,
    profileImage,
    status,
    categoryId,
    aadhaarUrl,
    storeImages,
    isEditable,
    isNameEnable,
    isPhoneEnable,
    createSuccessfully,
    isSubmit,
    errorMessage,
    testimonial,
    alternateMobileError,
    mobileNumberError,
    whatsappError,
    categoryError,
    descriptionError,
    startTimeError,
    closeTimeError,
    emailError,
    aadhaarError,
    profilePictureError,
    preferableWorkAreaError,
    fullNameError,
    id,
    fromMyRequest,
    uniqueId,
  ];
}
