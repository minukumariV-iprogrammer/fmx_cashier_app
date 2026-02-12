import 'package:equatable/equatable.dart';

class FaydaStoreEntity extends Equatable {
  final String faydaStoreId;
  final String merchantId;
  final String storeName;
  final String storeImage;
  final List<String> types;
  final String location;
  final bool isCoupons;
  final bool isOpen;
  final String activeDealCount;
  final String closeTime;
  final List<ProductCategoryEntity> productCategories;
  final num? total;

  const FaydaStoreEntity({
    required this.faydaStoreId,
    required this.merchantId,
    required this.storeName,
    required this.storeImage,
    required this.types,
    required this.location,
    required this.isCoupons,
    required this.isOpen,
    required this.activeDealCount,
    required this.closeTime,
    required this.productCategories,
    required this.total,
  });

  @override
  List<Object?> get props => [
    faydaStoreId,
    merchantId,
    storeName,
    storeImage,
    types,
    location,
    isCoupons,
    isOpen,
    activeDealCount,
    closeTime,
    productCategories,
    total
  ];
}

class ProductCategoryEntity extends Equatable {
  final dynamic categoryId;
  final String categoryName;
  final String categoryLogo;
  final List<SubcategoryEntity> subcategories;

  const ProductCategoryEntity({
    required this.categoryId,
    required this.categoryName,
    required this.categoryLogo,
    required this.subcategories,
  });

  @override
  List<Object?> get props => [categoryId, categoryName, categoryLogo, subcategories];
}

class SubcategoryEntity extends Equatable {
  final dynamic id;
  final String subcategoryName;

  const SubcategoryEntity({
    required this.id,
    required this.subcategoryName,
  });

  @override
  List<Object?> get props => [id, subcategoryName];
}