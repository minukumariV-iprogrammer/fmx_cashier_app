class CreateClassifiedAdResponseModel {
  CreateClassifiedAdResponseModel({
      this.success, 
      this.message, 
      this.data,});

  CreateClassifiedAdResponseModel.fromJson(dynamic json) {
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
      this.uniqueId,});

  Data.fromJson(dynamic json) {
    uniqueId = json['uniqueId'];
  }
  String? uniqueId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['uniqueId'] = uniqueId;
    return map;
  }

}