import '../../../home/domain/entities/service_category.dart';
import '../../domain/entities/service_provider_enitity.dart';

class ServiceProviderListResponse {
  final bool success;
  final String message;
  final ServiceProviderListData? data;
  final DateTime? timestamp;

  ServiceProviderListResponse({
    required this.success,
    required this.message,
    this.data,
    this.timestamp,
  });

  factory ServiceProviderListResponse.fromJson(Map<String, dynamic> json) => ServiceProviderListResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? ServiceProviderListData.fromJson(json['data']) : null,
      timestamp: json['timestamp'] != null
          ? DateTime.tryParse(json['timestamp'])
          : null,
    );
}

class ServiceProviderListData {
  final List<ServiceProviderList>? result;
  final int? total;

  ServiceProviderListData({this.result, this.total});

  factory ServiceProviderListData.fromJson(Map<String, dynamic> json) => ServiceProviderListData(
      result: (json['result'] as List<dynamic>?)
          ?.map((e) => ServiceProviderList.fromJson(e))
          .toList(),
      total: json['total'],
    );
}

class ServiceProviderList extends SpList{
  final String? customerId;
  final Customer? customer;
  final String? cityId;
  final City? city;
  final String? fullName;
  final String? phone;
  final String? whatsappNo;
  final String? google;
  final String? icon;
  final String? secondaryPhoneNumber;
  final String? description;
  final ServiceCategory? serviceCategory;
  final String? serviceCategoryId;
  final String? rejectionReason;
  final num? totalExperience;
  final String? chargesStartFrom;
  final String? preferableWorkArea;
  final List<String>? internalNotes;
  final String? createdAt;
  final DateTime? updatedAt;
  final String? createdByType;
  final String? updatedByType;
  final String? createdBy;
  final String? updatedBy;
  final bool? isActive;
  final bool? isDeleted;

  ServiceProviderList({
    required super.id,
    required super.status,
    required super.openingTime,
    required super.closingTime,
    required super.testimonial,
    required super.testimonialData,
    this.customerId,
    this.customer,
    this.cityId,
    this.city,
    this.fullName,
    this.phone,
    this.whatsappNo,
    super.instagram,
    super.facebook,
    super.youtube,
    this.google,
    this.icon,
    super.email,
    this.secondaryPhoneNumber,
    this.description,
    this.serviceCategory,
    this.serviceCategoryId,
    this.rejectionReason,
    super.uniqueId,
    this.totalExperience,
    this.chargesStartFrom,
    this.preferableWorkArea,
    super.preferableWorkAddress,
    super.openDays,
    super.aadhaarNumber,
    super.aadhaarUrl,
    super.storeImages,
    this.internalNotes,
    this.createdAt,
    this.updatedAt,
    this.createdByType,
    this.updatedByType,
    this.createdBy,
    this.updatedBy,
    this.isActive,
    this.isDeleted,
  }): super(
    mobileNumber: phone ?? '--',
    name: fullName ?? '--',
    imageUrl: icon ?? '--',
    experience:totalExperience ?? 0,
    date: createdAt,
    address: preferableWorkArea ?? '--',
    budget:chargesStartFrom ?? '--',
    category: serviceCategory ?? ServiceCategory(),
    specialization: description ?? '--',
    alternateNumber: secondaryPhoneNumber,
    whatsApp: whatsappNo,
  );

  factory ServiceProviderList.fromJson(Map<String, dynamic> json) => ServiceProviderList(
      id: json['id'] as String? ?? '',
      customerId: json['customerId'] as String?,
      customer: json['customer'] != null
          ? Customer.fromJson(json['customer'] as Map<String, dynamic>)
          : null,
      cityId: json['cityId'] as String?,
      city: json['city'] != null
          ? City.fromJson(json['city'] as Map<String, dynamic>)
          : null,
      fullName: json['fullName'] as String?,
      phone: json['phone'] as String?,
      whatsappNo: json['whatsappNo'] as String?,
      instagram: json['instagram'] as String?,
      facebook: json['facebook'] as String?,
      youtube: json['youtube'] as String?,
      google: json['google'] as String?,
      icon: json['icon'] as String?,
      email: json['email'] as String?,
      secondaryPhoneNumber: json['secondaryPhoneNumber'] as String?,
      status: json['status'] as String? ?? '',
      description: json['description'] as String?,
      serviceCategory: json['serviceCategory'] != null
          ? ServiceCategory.fromJson(json['serviceCategory'] as Map<String, dynamic>)
          : null,
      serviceCategoryId: json['serviceCategoryId'] as String?,
      rejectionReason: json['rejectionReason'] as String?,
      uniqueId: json['uniqueId'] as String?,
      totalExperience: json['totalExperience'] as num? ?? 0,
      chargesStartFrom: json['chargesStartFrom'] as String?,
      preferableWorkArea: json['preferableWorkArea'] ?? '--',
      preferableWorkAddress: (json['preferableWorkAddress'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      openDays: (json['openDays'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      openingTime: json['openingTime'] as String? ?? '',
      closingTime: json['closingTime'] as String? ?? '',
      aadhaarNumber: json['aadhaarNumber'] as String?,
      aadhaarUrl: json['aadhaarUrl'] as String?,
      storeImages: (json['storeImages'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      testimonial: (json['testimonial'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ?? [],
      testimonialData: (json['testimonialData'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ?? [],
      internalNotes: (json['internalNotes'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),

      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'])
          : null,
      createdByType: json['createdByType'] as String?,
      updatedByType: json['updatedByType'] as String?,
      createdBy: json['createdBy'] as String?,
      updatedBy: json['updatedBy'] as String?,
      isActive: json['isActive'] as bool?,
      isDeleted: json['isDeleted'] as bool?,
    );
}

class Customer {
  final String? id;
  final String? phone;
  final String? name;

  Customer({this.id, this.phone, this.name});

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
      id: json['id'],
      phone: json['phone'],
      name: json['name'],
    );
}

class City {
  final String? id;
  final String? name;

  City({this.id, this.name});

  factory City.fromJson(Map<String, dynamic> json) => City(
      id: json['id'],
      name: json['name'],
    );
}