class VerifyOtpRequestModel {
  VerifyOtpRequestModel({
      this.phone, 
      this.otp,
      this.projectId,
      this.fcmToken,
      this.platform,
      this.portal,});

  VerifyOtpRequestModel.fromJson(dynamic json) {
    phone = json['phone'];
    otp = json['otp'];
    portal = json['portal'];
    fcmToken = json['fcmToken'];
    platform = json['platform'];
    projectId = json['projectId'];
  }
  String? phone;
  String? otp;
  String? portal;
  String? fcmToken;
  String? platform;
  String? projectId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['phone'] = phone;
    map['otp'] = otp;
    map['portal'] = portal;
    map['fcmToken'] = fcmToken;
    map['platform'] = platform;
    map['projectId'] = projectId;
    return map;
  }

}