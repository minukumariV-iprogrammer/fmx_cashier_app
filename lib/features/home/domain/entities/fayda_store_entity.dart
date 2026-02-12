class FaydaStoreEntity {
  final String faydaStoreId;
  final String storeName;
  final List<String> types;
  final String location;
  final bool isCoupons;
  final bool isOpen;
  final String activeDealCount;
  final String closeTime;

  FaydaStoreEntity({
    required this.faydaStoreId,
    required this.storeName,
    required this.types,
    required this.location,
    required this.isCoupons,
    required this.isOpen,
    required this.activeDealCount,
    required this.closeTime,
  });
}
