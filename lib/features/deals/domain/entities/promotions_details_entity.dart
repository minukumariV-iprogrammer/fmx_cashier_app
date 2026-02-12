import 'package:equatable/equatable.dart';
class PromotionsDetailsEntity extends Equatable {
  final String dealId;
  final String promotionId;
  final List<String> imageUrls;
  final String dealType;
  final String expiryDate;
  final String storeName;
  final String storeLogo;
  final String storeId;
  final String categoryName;
  final String productName;
  final String discountedPrice;
  final String originalPrice;
  final String cashBack;
  final String cashBackType;
  final String discountPercentage;
  final String finalPrice;
  final String validUntil;
  final bool soldOut;
  final bool isFavorite;
  final List<DealSectionEntity> sections;

  const PromotionsDetailsEntity({
    required this.dealId,
    required this.promotionId,
    required this.imageUrls,
    required this.dealType,
    required this.expiryDate,
    required this.storeName,
    required this.storeId,
    required this.storeLogo,
    required this.categoryName,
    required this.productName,
    required this.discountedPrice,
    required this.originalPrice,
    required this.cashBack,
    required this.cashBackType,
    required this.discountPercentage,
    required this.finalPrice,
    required this.validUntil,
    required this.soldOut,
    required this.isFavorite,
    required this.sections,
  });

  @override
  List<Object?> get props => [
    dealId,
    promotionId,
    imageUrls,
    dealType,
    expiryDate,
    storeName,
    storeId,
    storeLogo,
    categoryName,
    productName,
    discountedPrice,
    originalPrice,
    cashBack,
    cashBackType,
    discountPercentage,
    finalPrice,
    validUntil,
    soldOut,
    isFavorite,
    sections,
  ];
}

class DealSectionEntity extends Equatable {
  final String title;
  final String description;
  final bool isExpanded;
  final String content;

  const DealSectionEntity({
    required this.title,
    required this.description,
    required this.isExpanded,
    required this.content,
  });

  @override
  List<Object?> get props => [
    title,
    description,
    isExpanded,
    content,
  ];
}
