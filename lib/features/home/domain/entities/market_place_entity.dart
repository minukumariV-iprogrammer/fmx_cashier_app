import 'package:equatable/equatable.dart';

class MarketplaceItemEntity extends Equatable {
  final String id;
  final String name;
  final String price;
  final String? shareInfo;
  final String? additionalInfo;
  final String? imageUrl;

  const MarketplaceItemEntity({
    required this.id,
    required this.name,
    required this.price,
    this.shareInfo,
    this.additionalInfo,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    price,
    shareInfo,
    additionalInfo,
    imageUrl,
  ];
}