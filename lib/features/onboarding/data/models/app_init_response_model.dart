class AppInitResponseModel {
  AppInitResponseModel({
      this.success, 
      this.message, 
      this.data,});

  AppInitResponseModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  bool? success;
  String? message;
  Data? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

class Data {
  Data({
      this.status, 
      this.latestVersion, 
      this.termAndConditions,});

  Data.fromJson(dynamic json) {
    status = json['status'];
    latestVersion = json['latestVersion'];
    termAndConditions = json['termAndConditions'];
  }
  String? status;
  String? latestVersion;
  String? termAndConditions;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['latestVersion'] = latestVersion;
    map['termAndConditions'] = termAndConditions;
    return map;
  }

}