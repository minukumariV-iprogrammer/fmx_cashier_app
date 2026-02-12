class TermAndConditionsResponseModel {
  TermAndConditionsResponseModel({
      this.success, 
      this.message, 
      this.data,});

  TermAndConditionsResponseModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Data.fromJson(v));
      });
    }
  }
  bool? success;
  String? message;
  List<Data>? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Data {
  Data({
      this.id, 
      this.type, 
      this.description,});

  Data.fromJson(dynamic json) {
    id = json['id'];
    type = json['type'];
    description = json['description'];
  }
  num? id;
  String? type;
  String? description;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['type'] = type;
    map['description'] = description;
    return map;
  }

}