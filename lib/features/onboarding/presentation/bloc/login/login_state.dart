part of 'login_bloc.dart';

class LoginState extends Equatable {
  const LoginState({
    this.status = LoginStatus.initial,
    this.countryDialCode = '+91',
    this.countryISOCode = 'IN',
    this.localPhoneNumber = '',
    this.isPhoneNumberValid = false,
    this.isPhoneNumberValidMessage = '',
    this.errorMessage,
    this.referralCode = '',
    this.referralCodeStatus = ReferralValidationStatus.initial,
    this.referralCodeMessage,
  });

  final LoginStatus status;
  final String countryDialCode;
  final String countryISOCode;
  final String localPhoneNumber;
  final bool isPhoneNumberValid;
  final String? isPhoneNumberValidMessage;
  final String? errorMessage;
  final String referralCode;
  final ReferralValidationStatus referralCodeStatus;
  final String? referralCodeMessage;

  // bool get isSubmissionAllowed {
  //   final isPhoneValid = isPhoneNumberValid;
  //   final isReferralValid = referralCode.isEmpty || referralCodeStatus == ReferralValidationStatus.valid;
  //   return isPhoneValid && isReferralValid;
  // }
  bool get isSubmissionAllowed {
    final isPhoneValid = isPhoneNumberValid;
    // The referral code is considered valid if it's empty OR if it has been entered and successfully validated.
    final isReferralValid = referralCode.isEmpty || referralCodeStatus == ReferralValidationStatus.valid;
    return isPhoneValid && isReferralValid;
  }

  LoginState copyWith({
    LoginStatus? status,
    String? countryDialCode,
    String? countryISOCode,
    String? localPhoneNumber,
    bool? isPhoneNumberValid,
    String? isPhoneNumberValidMessage,
    String? errorMessage,
    bool clearErrorMessage = false,
    String? referralCode,
    ReferralValidationStatus? referralCodeStatus,
    String? referralCodeMessage,
    bool clearReferralCodeMessage = false,
  }) => LoginState(
      status: status ?? this.status,
      countryDialCode: countryDialCode ?? this.countryDialCode,
      countryISOCode: countryISOCode ?? this.countryISOCode,
      localPhoneNumber: localPhoneNumber ?? this.localPhoneNumber,
      isPhoneNumberValid: isPhoneNumberValid ?? this.isPhoneNumberValid,
      errorMessage: clearErrorMessage ? null : errorMessage ?? this.errorMessage,
      isPhoneNumberValidMessage: isPhoneNumberValidMessage ?? this.isPhoneNumberValidMessage,
      referralCode: referralCode ?? this.referralCode,
      referralCodeStatus: referralCodeStatus ?? this.referralCodeStatus,
      referralCodeMessage: clearReferralCodeMessage ? null : referralCodeMessage ?? this.referralCodeMessage,
    );

  @override
  List<Object?> get props => [
    status,
    countryDialCode,
    countryISOCode,
    localPhoneNumber,
    isPhoneNumberValid,
    isPhoneNumberValidMessage,
    errorMessage,
    referralCode,
    referralCodeStatus,
    referralCodeMessage,
  ];
}