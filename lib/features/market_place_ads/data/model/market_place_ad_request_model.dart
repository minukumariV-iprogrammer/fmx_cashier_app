import '../../domain/entities/market_place_ad.dart';
class MarketplaceRequestModel {
  final String? title;
  final String? serviceCategoryId;
  final num? sellingPrice;
  final String? description;
  final String? zipCode;
  final String? cityName;
  final String? address;
  final String? name;
  final String? phone;
  final String? whatsAppNo;
  final String? alternatePhone;
  final String? email;
  final List<String>? images;
  final String? adsStartDate;
  final String? adsEndDate;

  const MarketplaceRequestModel({
    this.title,
    this.serviceCategoryId,
    this.sellingPrice,
    this.description,
    this.zipCode,
    this.cityName,
    this.address,
    this.name,
    this.phone,
    this.whatsAppNo,
    this.alternatePhone,
    this.email,
    this.images,
    this.adsStartDate,
    this.adsEndDate,
  });

  factory MarketplaceRequestModel.fromEntity(MarketplaceProductAd entity) => MarketplaceRequestModel(
      title: entity.title,
      serviceCategoryId: entity.serviceCategoryId,
      sellingPrice: entity.sellingPrice,
      description: entity.description,
      zipCode: entity.zipCode,
      cityName: entity.cityName,
      address: entity.address,
      name: entity.name,
      phone: entity.phone,
      whatsAppNo: entity.whatsAppNo,
      alternatePhone: entity.alternatePhone,
      email: entity.email,
      images: entity.images,
      adsStartDate: entity.adsStartDate.toIso8601String(),
      adsEndDate: entity.adsEndDate.toIso8601String(),
    );

  /// Converts the model instance to a JSON map.
  Map<String, dynamic> toJson() => {
      'title': title,
      'serviceCategoryId': serviceCategoryId,
      'sellingPrice': sellingPrice,
      'description': description,
      'zipCode': zipCode,
      'cityName': cityName,
      'address': address,
      'name': name,
      'phone': phone,
      'whatsAppNo': whatsAppNo,
      'alternatePhone': alternatePhone,
      'email': email,
      'images': images,
      'adsStartDate': adsStartDate,
      'adsEndDate': adsEndDate,
    };
}