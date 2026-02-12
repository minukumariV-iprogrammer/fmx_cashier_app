import 'package:equatable/equatable.dart';

import '../../../home/domain/entities/service_category.dart';

class SpList extends Equatable {
  final String? id;
  final String mobileNumber;
  final String imageUrl;
  final String name;
  final ServiceCategory category;
  final String specialization;
  final String address;
  final num experience;
  final String openingTime;
  final String closingTime;
  final String budget;
  final List<String> testimonial;
  final List<String> testimonialData;
  final String? date;
  final String? status;
  final String? whatsApp;
  final String? instagram;
  final String? facebook;
  final String? youtube;
  final String? email;
  final List<String>? storeImages;
  final List<String>? preferableWorkAddress;
  final String? aadhaarNumber;
  final String? aadhaarUrl;
  final String? alternateNumber;
  final List<String>? openDays;
  final String? uniqueId;

  const SpList({
    required this.id,
    required this.mobileNumber,
    required this.imageUrl,
    required this.name,
    required this.category,
    required this.address,
    required this.budget,
    required this.experience,
    required this.specialization,
    required this.testimonial,
    required this.testimonialData,
    required this.openingTime,
    required this.closingTime,
    this.date,
    this.status,
    this.whatsApp,
    this.instagram,
    this.facebook,
    this.youtube,
    this.email,
    this.storeImages,
    this.preferableWorkAddress,
    this.aadhaarNumber,
    this.aadhaarUrl,
    this.alternateNumber,
    this.openDays,
    this.uniqueId,
  });

  @override
  List<Object?> get props => [
    id,
    mobileNumber,
    imageUrl,
    name,
    category,
    address,
    budget,
    experience,
    specialization,
    testimonial,
    testimonialData,
    openingTime,
    closingTime,
    date,
    status,
    whatsApp,
    instagram,
    facebook,
    youtube,
    storeImages,
    preferableWorkAddress,
    aadhaarNumber,
    aadhaarUrl,
    alternateNumber,
    openDays,
    uniqueId
  ];
}
