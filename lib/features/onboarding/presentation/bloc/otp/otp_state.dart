part of 'otp_bloc.dart';

enum OtpStatus { initial, loading, success, failure, resent, resendLoading }

class OtpState extends Equatable {
  final String phoneNumber;
  final String? referralCode;
  final String otp;
  final bool isOtpComplete;
  final OtpStatus status;
  final bool isActive;
  final String? errorMessage;

  final bool isResendAllowed; // True when "Resend OTP" button is active
  final int timerDurationRemaining; // Current countdown value in seconds
  final bool isInLongCooldown; // True if the 15-minute cooldown is active
  final int resendAttemptCount; // Attempts in the current short cycle (0-3)
  final bool? isNewUser; // Flag from API response indicating if user is new

  const OtpState({
    required this.phoneNumber,
    this.referralCode,
    this.otp = '',
    this.isOtpComplete = false,
    this.status = OtpStatus.initial,
    this.isActive = true,
    this.errorMessage,
    this.isResendAllowed = false,
    this.timerDurationRemaining = OtpBloc._shortResendInterval, // Default to short interval
    this.isInLongCooldown = false,
    this.resendAttemptCount = 0,
    this.isNewUser,
  });

  OtpState copyWith({
    String? phoneNumber,
    String? referralCode,
    String? otp,
    bool? isOtpComplete,
    OtpStatus? status,
    bool? isActive,
    String? errorMessage,
    bool? removeErrorMessage,
    bool? isResendAllowed,
    int? timerDurationRemaining,
    bool? isInLongCooldown,
    int? resendAttemptCount,
    bool? isNewUser,
  }) => OtpState(
      phoneNumber: phoneNumber ?? this.phoneNumber,
      referralCode: referralCode ?? this.referralCode,
      otp: otp ?? this.otp,
      isOtpComplete: isOtpComplete ?? this.isOtpComplete,
      status: status ?? this.status,
      isActive: isActive ?? this.isActive,
      errorMessage: removeErrorMessage == true ? null : (errorMessage ?? this.errorMessage),
      isResendAllowed: isResendAllowed ?? this.isResendAllowed,
      timerDurationRemaining: timerDurationRemaining ?? this.timerDurationRemaining,
      isInLongCooldown: isInLongCooldown ?? this.isInLongCooldown,
      resendAttemptCount: resendAttemptCount ?? this.resendAttemptCount,
      isNewUser: isNewUser ?? this.isNewUser,
    );

  @override
  List<Object?> get props => [
    phoneNumber,
    referralCode,
    otp,
    isOtpComplete,
    status,
    isActive,
    errorMessage,
    isResendAllowed,
    timerDurationRemaining,
    isInLongCooldown,
    resendAttemptCount,
    isNewUser,
  ];
}