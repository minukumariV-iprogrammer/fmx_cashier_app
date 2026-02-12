// lib/features/create_ad/bloc/create_ad/market_place_ad_state.dart

part of 'create_ad_bloc.dart';

enum FormStatus { initial, loading, success, failure, invalid }

class CreateAdState extends Equatable {
  const CreateAdState({
    // Form values
    this.status = FormStatus.initial,
    this.jobId = '',
    this.title = '',
    this.company = '',
    this.experience = 0,
    this.jobType,
    this.monthlyIncome = 0,
    this.about = '',
    this.state,
    this.zipCode = '',
    this.city = '',
    this.address = '',
    this.mobileNumber = '',
    this.alternateMobile = '',
    this.whatsappNumber = '',
    this.email = '',
    this.startDate,
    this.endDate,
    this.profileImage,
    // Validation errors
    this.emailError,
    this.mobileNumberError,
    this.zipCodeError,
    this.startDateError,
    this.endDateError,
    this.experienceError,
  });

  // Form field values
  final FormStatus status;
  final String jobId;
  final String title;
  final String company;
  final num experience;
  final String? jobType;
  final num monthlyIncome;
  final String about;
  final String? state;
  final String zipCode;
  final String city;
  final String address;
  final String mobileNumber;
  final String alternateMobile;
  final String whatsappNumber;
  final String email;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? profileImage;

  // Validation error messages
  final String? emailError;
  final String? mobileNumberError;
  final String? zipCodeError;
  final String? startDateError;
  final String? endDateError;
  final String? experienceError;

  // A flag to check if the form is valid and ready for submission
  bool get isFormValid =>
      title.isNotEmpty &&
          company.isNotEmpty &&
          jobType != null &&
          state != null &&
          zipCode.isNotEmpty &&
          mobileNumber.isNotEmpty &&
          email.isNotEmpty &&
          startDate != null &&
          endDate != null &&
          emailError == null &&
          experienceError == null &&
          mobileNumberError == null &&
          zipCodeError == null &&
          startDateError == null &&
          endDateError == null;


  CreateAdState copyWith({
    FormStatus? status,
    String? jobId,
    String? title,
    String? company,
    num? experience,
    String? jobType,
    num? monthlyIncome,
    String? about,
    String? state,
    String? zipCode,
    String? city,
    String? address,
    String? mobileNumber,
    String? alternateMobile,
    String? whatsappNumber,
    String? email,
    DateTime? startDate,
    DateTime? endDate,
    String? profileImage,
    String? emailError,
    String? mobileNumberError,
    String? zipCodeError,
    String? startDateError,
    String? endDateError,
    String? experienceError,
  }) => CreateAdState(
      status: status ?? this.status,
      jobId: jobId ?? this.jobId,
      title: title ?? this.title,
      company: company ?? this.company,
      experience: experience ?? this.experience,
      jobType: jobType ?? this.jobType,
      monthlyIncome: monthlyIncome ?? this.monthlyIncome,
      about: about ?? this.about,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      city: city ?? this.city,
      address: address ?? this.address,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      alternateMobile: alternateMobile ?? this.alternateMobile,
      whatsappNumber: whatsappNumber ?? this.whatsappNumber,
      email: email ?? this.email,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      profileImage: profileImage ?? this.profileImage,
      emailError: emailError,
      mobileNumberError: mobileNumberError,
      zipCodeError: zipCodeError,
      startDateError: startDateError,
      endDateError: endDateError,
      experienceError: experienceError,
    );

  @override
  List<Object?> get props => [
    status,
    title,
    jobId,
    company,
    experience,
    jobType,
    monthlyIncome,
    about,
    state,
    zipCode,
    city,
    address,
    mobileNumber,
    alternateMobile,
    whatsappNumber,
    email,
    startDate,
    endDate,
    profileImage,
    emailError,
    mobileNumberError,
    zipCodeError,
    startDateError,
    endDateError,
    experienceError,
  ];
}