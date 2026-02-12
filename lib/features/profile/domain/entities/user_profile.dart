import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String title;
  final String firstName;
  final String lastName;
  final DateTime? dateOfBirth;
  final DateTime? dateOfAnniversary;
  final String gender;
  final String? email;
  final String mobile;
  final String? profileImage;
  final String? state;
  final String? zipCode;
  final String cityName;
  final String? occupation;
  final String? panCard;
  final String? addressLineOne;
  final String? addressLineTwo;
  final num? kycStatus;

  const UserProfile({
    required this.title,
    required this.firstName,
    required this.lastName,
    required this.dateOfBirth,
    required this.gender, required this.mobile, required this.cityName, this.dateOfAnniversary,
    this.email,
    this.profileImage,
    this.state,
    this.zipCode,
    this.occupation,
    this.panCard,
    this.addressLineOne,
    this.addressLineTwo,
    this.kycStatus,
  });

  @override
  List<Object?> get props => [
    title,
    firstName,
    lastName,
    dateOfBirth,
    dateOfAnniversary,
    gender,
    email,
    mobile,
    profileImage,
    state,
    zipCode,
    cityName,
    occupation,
    panCard,
    addressLineOne,
    addressLineTwo,
    kycStatus,
  ];

}