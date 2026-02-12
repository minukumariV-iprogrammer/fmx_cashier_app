/// otpMedium : "MOBILE"
/// otpRequestId : "EKCCWM6T1U"
/// otp : "123456"

class VerifyOtpWalletRequestModel {
  VerifyOtpWalletRequestModel({
      this.otpMedium, 
      this.otpRequestId, 
      this.otp,});

  VerifyOtpWalletRequestModel.fromJson(dynamic json) {
    otpMedium = json['otpMedium'];
    otpRequestId = json['otpRequestId'];
    otp = json['otp'];
  }
  String? otpMedium;
  String? otpRequestId;
  String? otp;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['otpMedium'] = otpMedium;
    map['otpRequestId'] = otpRequestId;
    map['otp'] = otp;
    return map;
  }

}