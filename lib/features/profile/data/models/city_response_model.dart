class CityResponseModel {
  CityResponseModel({
      this.success, 
      this.message, 
      this.data, 
      this.timestamp,});

  CityResponseModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Data.fromJson(v));
      });
    }
    timestamp = json['timestamp'];
  }
  bool? success;
  String? message;
  List<Data>? data;
  String? timestamp;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    map['timestamp'] = timestamp;
    return map;
  }

}

class Data {
  Data({
      this.id, 
      this.cityName,
      this.stateName,
      this.zone,
      this.icon, 
      this.pincode, 
      this.cityManagerId, 
      this.stateId, 
      this.isActive,});

  Data.fromJson(dynamic json) {
    id = json['id'];
    cityName = json['name'];
    stateName = json['state_name'];
    zone = json['zone'];
    icon = json['icon'];
    pincode = json['pincode'];
    cityManagerId = json['city_manager_id'];
    stateId = json['state_id'];
    isActive = json['is_active'];
  }
  String? id;
  String? cityName;
  String? stateName;
  String? zone;
  String? icon;
  int? pincode;
  String? cityManagerId;
  int? stateId;
  bool? isActive;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = cityName;
    map['state_name'] = stateName;
    map['zone'] = zone;
    map['icon'] = icon;
    map['pincode'] = pincode;
    map['city_manager_id'] = cityManagerId;
    map['state_id'] = stateId;
    map['is_active'] = isActive;
    return map;
  }

}