import 'package:equatable/equatable.dart';

class PromotionsEntity extends Equatable {
  final String id;
  final String storeName;
  final String productName;
  final String? mrpPrice;
  final String? discountedPrice;
  final String? finalPrice;
  final String? cashback;
  final String? cashBackType;
  final String? discountPercent;
  final String badge;
  final String? validUntil;
  final List<String> image;
  final bool isFavorite;
  final bool? isCoupon;
  final bool? soldOut;

  const PromotionsEntity({
    required this.id,
    required this.storeName,
    required this.productName,
    required this.badge, required this.image, required this.isFavorite, this.mrpPrice,
    this.discountedPrice,
    this.finalPrice,
    this.cashback,
    this.cashBackType,
    this.discountPercent,
    this.validUntil,
    this.isCoupon,
    this.soldOut,
  });

  @override
  List<Object?> get props => [
    id,
    storeName,
    productName,
    mrpPrice,
    discountedPrice,
    finalPrice,
    cashback,
    cashBackType,
    discountPercent,
    badge,
    validUntil,
    image,
    isFavorite,
    isCoupon,
    soldOut,
  ];
}