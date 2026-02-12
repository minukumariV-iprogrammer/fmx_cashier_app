class ReferralResponseModel {
  ReferralResponseModel({
      this.success, 
      this.message, 
      this.data, 
      this.timestamp,});

  ReferralResponseModel.fromJson(dynamic json) {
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
      this.exists,});

  Data.fromJson(dynamic json) {
    exists = json['exists'];
  }
  bool? exists;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['exists'] = exists;
    return map;
  }

}