class FundTransferRequestModel {
  FundTransferRequestModel({
      this.merchantDetailId, 
      this.amount, 
      this.productCode, 
      this.remarks, 
      this.otpMedium, 
      this.otp, 
      this.otpReferenceId,});

  FundTransferRequestModel.fromJson(dynamic json) {
    merchantDetailId = json['merchantDetailId'];
    amount = json['amount'];
    productCode = json['productCode'];
    remarks = json['remarks'];
    otpMedium = json['otpMedium'];
    otp = json['otp'];
    otpReferenceId = json['otpReferenceId'];
  }
  String? merchantDetailId;
  num? amount;
  String? productCode;
  String? remarks;
  String? otpMedium;
  String? otp;
  String? otpReferenceId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['merchantDetailId'] = merchantDetailId;
    map['amount'] = amount;
    map['productCode'] = productCode;
    map['remarks'] = remarks;
    map['otpMedium'] = otpMedium;
    map['otp'] = otp;
    map['otpReferenceId'] = otpReferenceId;
    return map;
  }

}