import 'package:equatable/equatable.dart';

class ClassifiedAd extends Equatable {
  final String title;
  final String adIcon;
  final String company;
  final num? experience;
  final String? jobType;
  final num? monthlyIncome;
  final String? about;
  final String state;
  final String zipCode;
  final String? city;
  final String? address;
  final String mobileNumber;
  final String? alternateMobile;
  final String? whatsappNumber;
  final String email;
  final DateTime? startDate;
  final DateTime? endDate;

  const ClassifiedAd({
    required this.title,
    required this.adIcon,
    required this.company,
    required this.state, required this.zipCode, required this.mobileNumber, required this.email, this.experience,
    this.jobType,
    this.monthlyIncome,
    this.about,
    this.city,
    this.address,
    this.alternateMobile,
    this.whatsappNumber,
    this.startDate,
    this.endDate,
  });

  @override
  List<Object?> get props => [title, company, mobileNumber, email];
}
