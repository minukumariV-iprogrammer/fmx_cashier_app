part of 'otp_bloc.dart';

abstract class OtpEvent extends Equatable {
  const OtpEvent();

  @override
  List<Object?> get props => [];
}

class OtpChanged extends OtpEvent {
  final String otp;
  final String type;
  final String? otpRequestId;
  const OtpChanged(this.otp, this.type, {this.otpRequestId});

  @override
  List<Object> get props => [otp, type];
}

class OtpSubmitted extends OtpEvent {
  final String type;
  final String? otpRequestId;
  final String? merchantDetailId;
  final String? amount;
  const OtpSubmitted(this.type, {this.otpRequestId, this.merchantDetailId, this.amount});
  @override
  List<Object> get props => [type];
}

class ResendOtpRequested extends OtpEvent {
  final String type;
  final String? otpRequestId;
  const ResendOtpRequested(this.type, {this.otpRequestId});
  @override
  List<Object> get props => [type];
}

// For timer functionality
class OtpTimerTicked extends OtpEvent {
  final int duration;
  const OtpTimerTicked(this.duration);

  @override
  List<Object> get props => [duration];
}

class ReSet extends OtpEvent {}