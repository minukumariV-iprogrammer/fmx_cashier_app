part of 'login_bloc.dart';
abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object> get props => [];
}

class CountryChanged extends LoginEvent {
  final String countryDialCode;
  final String countryISOCode;

  const CountryChanged(this.countryDialCode, this.countryISOCode);

  @override
  List<Object> get props => [countryDialCode, countryISOCode];
}

class LocalPhoneNumberChanged extends LoginEvent {
  final String localPhoneNumber;

  const LocalPhoneNumberChanged(this.localPhoneNumber);

  @override
  List<Object> get props => [localPhoneNumber];
}

class ReferralCodeChanged extends LoginEvent {
  final String referralCode;

  const ReferralCodeChanged(this.referralCode);

  @override
  List<Object> get props => [referralCode];
}

class SendOtpButtonPressed extends LoginEvent {}

class LoginStatusReset extends LoginEvent {}