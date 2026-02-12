
import '../../../home/domain/entities/service_category.dart';

class ServiceCategoryResponse {
  final bool success;
  final String message;
  final List<SPCategoryModel> data;
  final String timestamp;

  ServiceCategoryResponse({
    required this.success,
    required this.message,
    required this.data,
    required this.timestamp,
  });

  factory ServiceCategoryResponse.fromJson(Map<String, dynamic> json) => ServiceCategoryResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>? ?? [])
          .map((item) => SPCategoryModel.fromJson(item))
          .toList(),
      timestamp: json['timestamp'] ?? '',
    );
}



class SPCategoryModel extends ServiceCategory {
  final String? cityId;
  final String? displayOrder;
  final int? isDeleted;
  final String? createdBy;
  final String? updatedBy;
  final String? createdAt;
  final String? updatedAt;

  SPCategoryModel({
    required super.id,
    required String name,
    required String logo,
    this.cityId,
    this.displayOrder,
    this.isDeleted,
    this.createdBy,
    this.updatedBy,
    this.createdAt,
    this.updatedAt,
  }) : super(
    name: name,
    logo: logo,
  );

  factory SPCategoryModel.fromJson(Map<String, dynamic> json) => SPCategoryModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      logo: json['logo'] ?? '',
      cityId: json['cityId'] ?? '',
      displayOrder: json['displayOrder'] ?? '0',
      isDeleted: json['isDeleted'] ?? 0,
      createdBy: json['createdBy'] ?? '',
      updatedBy: json['updatedBy'],
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );

  @override
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'logo': logo,
    'cityId': cityId,
    'displayOrder': displayOrder,
    'isDeleted': isDeleted,
    'createdBy': createdBy,
    'updatedBy': updatedBy,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
  };
}