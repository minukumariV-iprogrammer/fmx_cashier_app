class WinnerEntity {
  final String name;
  final String shopName;
  final String shopId;
  final String avatarUrl;
  final String prize;
  final String userId;
  final bool? isClaimed;
  final bool? isMyCoupon;

  WinnerEntity({
    required this.name,
    required this.shopName,
    required this.shopId,
    required this.avatarUrl,
    required this.prize,
    required this.userId,
    required this.isMyCoupon,
    this.isClaimed,
  });
}
