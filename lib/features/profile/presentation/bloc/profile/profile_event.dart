part of 'profile_bloc.dart';


abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

// Events for new fields
class ProfileTitleChanged extends ProfileEvent {
  final String title;
  const ProfileTitleChanged(this.title);

  @override
  List<Object> get props => [title];
}

class ProfileFirstNameChanged extends ProfileEvent {
  final String firstName;
  const ProfileFirstNameChanged(this.firstName);

  @override
  List<Object> get props => [firstName];
}

class ProfileLastNameChanged extends ProfileEvent {
  final String lastName;
  const ProfileLastNameChanged(this.lastName);

  @override
  List<Object> get props => [lastName];
}

class AddressLineOneChanged extends ProfileEvent {
  final String addressLineOne;
  const AddressLineOneChanged(this.addressLineOne);

  @override
  List<Object> get props => [addressLineOne];
}

class AddressLineTwoChanged extends ProfileEvent {
  final String addressLineTwo;
  const AddressLineTwoChanged(this.addressLineTwo);

  @override
  List<Object> get props => [addressLineTwo];
}

class PanCardChanged extends ProfileEvent {
  final String panCard;
  const PanCardChanged(this.panCard);

  @override
  List<Object> get props => [panCard];
}


// Existing and retained events
class ProfileDobChanged extends ProfileEvent {
  final String dob;
  const ProfileDobChanged(this.dob);

  @override
  List<Object> get props => [dob];
}

class OccupationChanged extends ProfileEvent {
  final String occupation;
  const OccupationChanged(this.occupation);

  @override
  List<Object> get props => [occupation];
}

class EmailChanged extends ProfileEvent {
  final String email;
  const EmailChanged(this.email);

  @override
  List<Object> get props => [email];
}

class StateChanged extends ProfileEvent {
  final String state;
  const StateChanged(this.state);

  @override
  List<Object> get props => [state];
}

class CityChanged extends ProfileEvent {
  final String city;
  const CityChanged(this.city);

  @override
  List<Object> get props => [city];
}

class ZipCodeChanged extends ProfileEvent {
  final String zipCode;
  const ZipCodeChanged(this.zipCode);

  @override
  List<Object> get props => [zipCode];
}

class MobileNumberChanged extends ProfileEvent {
  final String mobileNumber;
  const MobileNumberChanged(this.mobileNumber);

  @override
  List<Object> get props => [mobileNumber];
}

class DateOfBirthChanged extends ProfileEvent {
  final DateTime dateOfBirth;
  const DateOfBirthChanged(this.dateOfBirth);

  @override
  List<Object> get props => [dateOfBirth];
}

class DateOfAnniversaryChanged extends ProfileEvent {
  final DateTime dateOfAnniversary;
  const DateOfAnniversaryChanged(this.dateOfAnniversary);

  @override
  List<Object> get props => [dateOfAnniversary];
}

class ProfileGenderChanged extends ProfileEvent {
  final String gender;
  const ProfileGenderChanged(this.gender);

  @override
  List<Object> get props => [gender];
}

class ProfileSubmitted extends ProfileEvent {
  final Future<void> Function(UserProfile userProfile) onSaveCallback;
  const ProfileSubmitted({required this.onSaveCallback});
}

class EditFormSubmitted extends ProfileEvent {}

class FetchProfileData extends ProfileEvent {}

class LoadProfileData extends ProfileEvent {
  final UserProfile profile;
  const LoadProfileData(this.profile);

  @override
  List<Object> get props => [profile];
}

class UpdateImageUrl extends ProfileEvent {
  final String imageUrl;
  const UpdateImageUrl(this.imageUrl);

  @override
  List<Object> get props => [imageUrl];
}

class FetchUserDetails extends ProfileEvent {}

class LogoutEvent extends ProfileEvent {}

class DeleteAccountEvent extends ProfileEvent {}