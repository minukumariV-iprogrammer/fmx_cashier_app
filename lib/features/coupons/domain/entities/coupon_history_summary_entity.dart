class CouponHistorySummaryEntity {
  final num totalCoupons;
  final num wonCoupons;
  final num unclaimedCoupons;
  final String drawInfoText;

  const CouponHistorySummaryEntity({
    required this.totalCoupons,
    required this.wonCoupons,
    required this.unclaimedCoupons,
    required this.drawInfoText,
  });
}