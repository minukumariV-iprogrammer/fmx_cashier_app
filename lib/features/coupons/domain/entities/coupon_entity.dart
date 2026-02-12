

class CouponEntity {
  final bool isClaimed;
  final String? transactionId;
  final DateTime transactionDateTime;
  final String couponId;
  final String storeName;
  final String storeId;
  final String? storeAddress;
  final String storeDisplayId;
  final String expiredOn;

  const CouponEntity({
    required this.transactionDateTime, required this.couponId, required this.storeName, required this.storeId, required this.storeDisplayId, this.isClaimed = false,
    this.transactionId,
    this.storeAddress,
    required this.expiredOn
  });
}