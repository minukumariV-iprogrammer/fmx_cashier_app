class RewardsHistoryItemEntity {
  final String id;
  final String userId;
  final String coins;
  final String luckyCoupons;
  final String transactionType;
  final String source;
  final String? referenceId;
  final int quantity;
  final int totalAmount;
  final String transferType;
  final String? invoiceNumber;
  final String? createdAt;
  final String sourceLabel;
  final String storeLable;

  RewardsHistoryItemEntity({
    required this.id,
    required this.userId,
    required this.coins,
    required this.luckyCoupons,
    required this.transactionType,
    required this.source,
    this.referenceId,
    required this.quantity,
    required this.totalAmount,
    required this.transferType,
    this.invoiceNumber,
    this.createdAt,
    required this.sourceLabel,
    required this.storeLable,
  });
}
