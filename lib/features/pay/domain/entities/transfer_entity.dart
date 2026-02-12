class TransferEntity {
  final String merchantDetailId;
  final num amount;
  final String otp;
  final String otpReferenceId;
  final String productCode;
  final String remarks;
  final String otpMedium;

  const TransferEntity({
    required this.merchantDetailId,
    required this.amount,
    required this.otp,
    required this.otpReferenceId,
    required this.productCode,
    required this.remarks,
    required this.otpMedium,
  });
}