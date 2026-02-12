// lib/features/create_ad/bloc/create_ad/market_place_ad_event.dart

part of 'create_ad_bloc.dart';

abstract class CreateAdEvent extends Equatable {
  const CreateAdEvent();

  @override
  List<Object?> get props => [];
}

class TitleChanged extends CreateAdEvent {
  const TitleChanged(this.title);
  final String title;

  @override
  List<Object> get props => [title];
}

class CompanyChanged extends CreateAdEvent {
  const CompanyChanged(this.company);
  final String company;

  @override
  List<Object> get props => [company];
}

class ExperienceChanged extends CreateAdEvent {
  const ExperienceChanged(this.experience);
  final String experience;

  @override
  List<Object> get props => [experience];
}

class JobTypeChanged extends CreateAdEvent {
  const JobTypeChanged(this.jobType);
  final String jobType;

  @override
  List<Object> get props => [jobType];
}

class MonthlyIncomeChanged extends CreateAdEvent {
  const MonthlyIncomeChanged(this.monthlyIncome);
  final num monthlyIncome;

  @override
  List<Object> get props => [monthlyIncome];
}

class AboutChanged extends CreateAdEvent {
  const AboutChanged(this.about);
  final String about;

  @override
  List<Object> get props => [about];
}

class StateChanged extends CreateAdEvent {
  const StateChanged(this.state);
  final String state;

  @override
  List<Object> get props => [state];
}

class ZipCodeChanged extends CreateAdEvent {
  const ZipCodeChanged(this.zipCode);
  final String zipCode;

  @override
  List<Object> get props => [zipCode];
}

class CityChanged extends CreateAdEvent {
  const CityChanged(this.city);
  final String city;

  @override
  List<Object> get props => [city];
}

class AddressChanged extends CreateAdEvent {
  const AddressChanged(this.address);
  final String address;

  @override
  List<Object> get props => [address];
}

class MobileNumberChanged extends CreateAdEvent {
  const MobileNumberChanged(this.mobileNumber);
  final String mobileNumber;

  @override
  List<Object> get props => [mobileNumber];
}

class AlternateMobileChanged extends CreateAdEvent {
  const AlternateMobileChanged(this.alternateMobile);
  final String alternateMobile;

  @override
  List<Object> get props => [alternateMobile];
}

class WhatsappNumberChanged extends CreateAdEvent {
  const WhatsappNumberChanged(this.whatsappNumber);
  final String whatsappNumber;

  @override
  List<Object> get props => [whatsappNumber];
}

class EmailChanged extends CreateAdEvent {
  const EmailChanged(this.email);
  final String email;

  @override
  List<Object> get props => [email];
}

class StartDateChanged extends CreateAdEvent {
  const StartDateChanged(this.startDate);
  final DateTime startDate;

  @override
  List<Object> get props => [startDate];
}

class EndDateChanged extends CreateAdEvent {
  const EndDateChanged(this.endDate);
  final DateTime endDate;

  @override
  List<Object> get props => [endDate];
}

class FormSubmitted extends CreateAdEvent {}

class LoadPreData extends CreateAdEvent {}

class ClassifiedProfileImage extends CreateAdEvent{
  final String profileImage;

  const ClassifiedProfileImage(this.profileImage);
}
class ResetForm extends CreateAdEvent {}