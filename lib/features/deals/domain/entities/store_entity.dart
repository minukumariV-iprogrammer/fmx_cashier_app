import 'package:equatable/equatable.dart';

import 'promotions_entity.dart';

class StoreEntity extends Equatable {
  final String storeId;
  final String storeImage;
  final String storeName;
  final String storeLocation;
  final String storeTag;
  final bool isFeatured;
  final List<PromotionsEntity> promotions;

  const StoreEntity({
    required this.storeId,
    required this.storeImage,
    required this.storeName,
    required this.storeLocation,
    required this.storeTag,
    required this.isFeatured,
    required this.promotions,
  });

  @override
  List<Object?> get props => [
    storeId,
    storeImage,
    storeName,
    storeLocation,
    storeTag,
    isFeatured,
    promotions,
  ];
}
