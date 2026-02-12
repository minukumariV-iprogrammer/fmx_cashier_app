import 'package:equatable/equatable.dart';


/// Represents a marketplace product advertisement entity within the application's domain layer.
class MarketplaceProductAd extends Equatable {
  // --- Required Fields ---
  final String title;
  final String serviceCategoryId;
  final num? sellingPrice;
  final String zipCode;
  final String cityName;
  final String phone;
  final DateTime adsStartDate;
  final DateTime adsEndDate;
  final String? description;
  final String? address;
  final String? name;
  final String? whatsAppNo;
  final String? alternatePhone;
  final String? email;
  final List<String>? images;

  const MarketplaceProductAd({
    required this.title,
    required this.serviceCategoryId,
    required this.sellingPrice,
    required this.zipCode,
    required this.cityName,
    required this.phone,
    required this.adsStartDate,
    required this.adsEndDate,
    this.description,
    this.address,
    this.name,
    this.whatsAppNo,
    this.alternatePhone,
    this.email,
    this.images,
  });

  @override
  List<Object?> get props => [
    title,
    serviceCategoryId,
    sellingPrice,
    zipCode,
    cityName,
    phone,
    adsStartDate,
    adsEndDate,
    name,
    email,
    whatsAppNo,
    alternatePhone,
    description,
    address,
    images,
  ];
}