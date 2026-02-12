class SendOtpResponseModel {
  SendOtpResponseModel({
      this.success, 
      this.message, 
      this.data, 
      this.timestamp,});

  SendOtpResponseModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    timestamp = json['timestamp'];
  }
  bool? success;
  String? message;
  Data? data;
  String? timestamp;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    map['timestamp'] = timestamp;
    return map;
  }

}

class Data {
  Data({
      this.otp,});

  Data.fromJson(dynamic json) {
    otp = json['otp'];
  }
  String? otp;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['otp'] = otp;
    return map;
  }

}