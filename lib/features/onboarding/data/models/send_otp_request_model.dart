class SendOtpRequestModel {
  SendOtpRequestModel({
      this.phone, 
      this.referralCode,
      this.projectId,
      this.fcmToken,
      this.platform});

  SendOtpRequestModel.fromJson(dynamic json) {
    phone = json['phone'];
    referralCode = json['referralCode'];
    projectId = json['projectId'];
    fcmToken = json['fcmToken'];
    platform = json['platform'];
  }
  String? phone;
  String? referralCode;
  String? projectId;
  String? fcmToken;
  String? platform;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['phone'] = phone;
    map['referralCode'] = referralCode;
    map['projectId'] = projectId;
    map['fcmToken'] = fcmToken;
    map['platform'] = platform;

    return map;
  }

}