part of 'profile_bloc.dart';



enum ProfileFetchStatus { initial, loading, success, failure }
enum FormSubmissionStatus { initial, inProgress, success, failure,invalid }
enum LogoutStatus { initial, inProgress, success, failure,loading }
enum DeleteAccountStatus { initial, loading, success, failure }

class ProfileState extends Equatable {
  // Status & Data
  final ProfileFetchStatus fetchStatus;
  final UserProfile? user;
  final String? profileImageUrl;
  final FormSubmissionStatus formStatus;
  final SaveProfileEntity? saveProfileEntity;
  final LogoutStatus logoutStatus;
  final DeleteAccountStatus deleteAccountStatus;
  final num? kycStatus;
  final String? errorMessage;

  // Form Fields
  final String title;
  final String firstName;
  final String lastName;
  final String dob;
  final DateTime? dateOfBirth;
  final DateTime? dateOfAnniversary;
  final String? email;
  final String? phoneNumber;
  final String gender;
  final String? occupation;
  final String? state;
  final String? city;
  final String? zipCode;
  final String? addressLineOne;
  final String? addressLineTwo;
  final String? panCard;

  // Validation Error Messages
  final String? emailError;
  final String? mobileNumberError;
  final String? zipCodeError;
  final String? dateOfBirthError;
  final String? panCardError;
  final String? dateOfAnniversaryError;

  // Original values for change comparison
  final String? originalTitle;
  final String? originalFirstName;
  final String? originalLastName;
  final DateTime? originalDateOfBirth;
  final DateTime? originalDateOfAnniversary;
  final String? originalEmail;
  final String? originalPhoneNumber;
  final String? originalGender;
  final String? originalOccupation;
  final String? originalProfileImageUrl;
  final String? originalState;
  final String? originalCity;
  final String? originalZipCode;
  final String? originalAddressLineOne;
  final String? originalAddressLineTwo;
  final String? originalPanCard;

  const ProfileState({
    this.fetchStatus = ProfileFetchStatus.initial,
    this.user,
    this.profileImageUrl,
    this.title = '',
    this.firstName = '',
    this.lastName = '',
    this.dob = '',
    this.dateOfBirth,
    this.dateOfAnniversary,
    this.email,
    this.phoneNumber,
    this.gender = '',
    this.occupation,
    this.state,
    this.city,
    this.zipCode,
    this.addressLineOne,
    this.addressLineTwo,
    this.panCard,
    this.formStatus = FormSubmissionStatus.initial,
    this.saveProfileEntity,
    this.emailError,
    this.mobileNumberError,
    this.zipCodeError,
    this.dateOfBirthError,
    this.panCardError,
    this.dateOfAnniversaryError,
    this.errorMessage,
    this.logoutStatus = LogoutStatus.initial,
    this.deleteAccountStatus = DeleteAccountStatus.initial,
    this.originalTitle,
    this.originalFirstName,
    this.originalLastName,
    this.originalDateOfBirth,
    this.originalDateOfAnniversary,
    this.originalEmail,
    this.originalPhoneNumber,
    this.originalGender,
    this.originalOccupation,
    this.originalProfileImageUrl,
    this.originalState,
    this.originalCity,
    this.originalZipCode,
    this.originalAddressLineOne,
    this.originalAddressLineTwo,
    this.originalPanCard,
    this.kycStatus,
  });

  // Getters for computed properties
  bool get isFormValid =>
      title.isNotEmpty &&
          firstName.isNotEmpty &&
          lastName.isNotEmpty &&
          dateOfBirth != null &&
          email != null &&
          email!.isNotEmpty &&
          zipCode != null &&
          zipCode!.isNotEmpty &&
          emailError == null &&
          mobileNumberError == null &&
          zipCodeError == null &&
          dateOfBirthError == null &&
          panCardError == null &&
          dateOfAnniversaryError == null;

  bool get hasChanged =>
      (title).trim() != (originalTitle ?? '').trim() ||
          (firstName).trim() != (originalFirstName ?? '').trim() ||
          (lastName).trim() != (originalLastName ?? '').trim() ||
          (email ?? '').trim() != (originalEmail ?? '').trim() ||
          (phoneNumber ?? '').trim() != (originalPhoneNumber ?? '').trim() ||
          (gender).trim() != (originalGender ?? '').trim() ||
          (occupation ?? '').trim() != (originalOccupation ?? '').trim() ||
          (state ?? '').trim() != (originalState ?? '').trim() ||
          (city ?? '').trim() != (originalCity ?? '').trim() ||
          (zipCode ?? '').trim() != (originalZipCode ?? '').trim() ||
          (addressLineOne ?? '').trim() != (originalAddressLineOne ?? '').trim() ||
          (addressLineTwo ?? '').trim() != (originalAddressLineTwo ?? '').trim() ||
          (panCard ?? '').trim() != (originalPanCard ?? '').trim() ||
          (profileImageUrl ?? '').trim() != (originalProfileImageUrl ?? '').trim() ||
          !_isSameDate(dateOfBirth, originalDateOfBirth) ||
          !_isSameDate(dateOfAnniversary, originalDateOfAnniversary);

  ProfileState copyWith({
    ProfileFetchStatus? fetchStatus,
    UserProfile? user,
    String? profileImageUrl,
    String? title,
    String? firstName,
    String? lastName,
    String? dob,
    DateTime? dateOfBirth,
    DateTime? dateOfAnniversary,
    String? email,
    String? phoneNumber,
    String? gender,
    String? occupation,
    String? state,
    String? city,
    String? zipCode,
    String? addressLineOne,
    String? addressLineTwo,
    String? panCard,
    FormSubmissionStatus? formStatus,
    SaveProfileEntity? saveProfileEntity,
    String? emailError,
    String? mobileNumberError,
    String? zipCodeError,
    String? dateOfBirthError,
    String? panCardError,
    String? dateOfAnniversaryError,
    String? errorMessage,
    LogoutStatus? logoutStatus,
    DeleteAccountStatus? deleteAccountStatus,
    String? originalTitle,
    String? originalFirstName,
    String? originalLastName,
    DateTime? originalDateOfBirth,
    DateTime? originalDateOfAnniversary,
    String? originalEmail,
    String? originalPhoneNumber,
    String? originalGender,
    String? originalOccupation,
    String? originalProfileImageUrl,
    String? originalState,
    String? originalCity,
    String? originalZipCode,
    String? originalAddressLineOne,
    String? originalAddressLineTwo,
    String? originalPanCard,
    num? kycStatus,
  }) => ProfileState(
      fetchStatus: fetchStatus ?? this.fetchStatus,
      user: user ?? this.user,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      title: title ?? this.title,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      dob: dob ?? this.dob,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      dateOfAnniversary: dateOfAnniversary ?? this.dateOfAnniversary,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      gender: gender ?? this.gender,
      occupation: occupation ?? this.occupation,
      state: state ?? this.state,
      city: city ?? this.city,
      zipCode: zipCode ?? this.zipCode,
      addressLineOne: addressLineOne ?? this.addressLineOne,
      addressLineTwo: addressLineTwo ?? this.addressLineTwo,
      panCard: panCard ?? this.panCard,
      formStatus: formStatus ?? this.formStatus,
      saveProfileEntity: saveProfileEntity ?? this.saveProfileEntity,
      emailError: emailError,
      mobileNumberError: mobileNumberError,
      zipCodeError: zipCodeError,
      dateOfBirthError: dateOfBirthError,
      panCardError: panCardError,
      dateOfAnniversaryError: dateOfAnniversaryError,
      errorMessage: errorMessage ?? this.errorMessage,
      logoutStatus: logoutStatus ?? this.logoutStatus,
      deleteAccountStatus: deleteAccountStatus ?? this.deleteAccountStatus,
      originalTitle: originalTitle ?? this.originalTitle,
      originalFirstName: originalFirstName ?? this.originalFirstName,
      originalLastName: originalLastName ?? this.originalLastName,
      originalDateOfBirth: originalDateOfBirth ?? this.originalDateOfBirth,
      originalDateOfAnniversary: originalDateOfAnniversary ?? this.originalDateOfAnniversary,
      originalEmail: originalEmail ?? this.originalEmail,
      originalPhoneNumber: originalPhoneNumber ?? this.originalPhoneNumber,
      originalGender: originalGender ?? this.originalGender,
      originalOccupation: originalOccupation ?? this.originalOccupation,
      originalProfileImageUrl: originalProfileImageUrl ?? this.originalProfileImageUrl,
      originalState: originalState ?? this.originalState,
      originalCity: originalCity ?? this.originalCity,
      originalZipCode: originalZipCode ?? this.originalZipCode,
      originalAddressLineOne: originalAddressLineOne ?? this.originalAddressLineOne,
      originalAddressLineTwo: originalAddressLineTwo ?? this.originalAddressLineTwo,
      originalPanCard: originalPanCard ?? this.originalPanCard,
      kycStatus: kycStatus ?? this.kycStatus,

    );

  @override
  List<Object?> get props => [
    fetchStatus,
    user,
    profileImageUrl,
    title,
    firstName,
    lastName,
    dob,
    dateOfBirth,
    dateOfAnniversary,
    email,
    phoneNumber,
    gender,
    occupation,
    state,
    city,
    zipCode,
    addressLineOne,
    addressLineTwo,
    panCard,
    formStatus,
    saveProfileEntity,
    emailError,
    mobileNumberError,
    zipCodeError,
    dateOfBirthError,
    panCardError,
    dateOfAnniversaryError,
    errorMessage,
    logoutStatus,
    deleteAccountStatus,
    originalTitle,
    originalFirstName,
    originalLastName,
    originalDateOfBirth,
    originalDateOfAnniversary,
    originalEmail,
    originalPhoneNumber,
    originalGender,
    originalOccupation,
    originalProfileImageUrl,
    originalState,
    originalCity,
    originalZipCode,
    originalAddressLineOne,
    originalAddressLineTwo,
    originalPanCard,
    kycStatus,
  ];

  bool _isSameDate(DateTime? a, DateTime? b) {
    if (a == null || b == null) return a == b;
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
