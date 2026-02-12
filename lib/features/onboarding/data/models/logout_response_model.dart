class LogoutResponseModel {
  LogoutResponseModel({
      this.success, 
      this.message, 
      this.timestamp,});

  LogoutResponseModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    timestamp = json['timestamp'];
  }
  bool? success;
  String? message;
  String? timestamp;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    map['timestamp'] = timestamp;
    return map;
  }

}