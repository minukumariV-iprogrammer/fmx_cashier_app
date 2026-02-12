import '../../domain/entities/city_address_entity.dart';

/// success : true
/// message : "Request successful"
/// data : [{"id":"242aed1f-cd86-4cd0-87c7-4cc85a258916","addressLine":"dhule"},{"id":"6956a294-3e37-407e-8226-d8c70e427a4d","addressLine":"amravati"},{"id":"9a8b873b-2dff-416c-8a93-824dff28de25","addressLine":"pune"},{"id":"ac039033-8d1d-4dd1-979d-862757edce5e","addressLine":"kalusbai"},{"id":"ea3fd8a4-7913-4a94-a372-3ee013a1861d","addressLine":"nasik"},{"id":"eb947858-329a-469b-a83a-58c78390a698","addressLine":"mumbai"}]
/// timestamp : "2025-06-20T08:52:48.406Z"

class WorkAreaResponseModel {
  WorkAreaResponseModel({
      bool? success, 
      String? message, 
      List<CitiesAddress>? data,
      String? timestamp,}){
    _success = success;
    _message = message;
    _data = data;
    _timestamp = timestamp;
}

  WorkAreaResponseModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(CitiesAddress.fromJson(v));
      });
    }
    _timestamp = json['timestamp'];
  }
  bool? _success;
  String? _message;
  List<CitiesAddress>? _data;
  String? _timestamp;
WorkAreaResponseModel copyWith({  bool? success,
  String? message,
  List<CitiesAddress>? data,
  String? timestamp,
}) => WorkAreaResponseModel(  success: success ?? _success,
  message: message ?? _message,
  data: data ?? _data,
  timestamp: timestamp ?? _timestamp,
);
  bool? get success => _success;
  String? get message => _message;
  List<CitiesAddress>? get data => _data;
  String? get timestamp => _timestamp;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    map['timestamp'] = _timestamp;
    return map;
  }

}

/// id : "242aed1f-cd86-4cd0-87c7-4cc85a258916"
/// addressLine : "dhule"

class CitiesAddress extends CityAddressEntity{
  CitiesAddress({
      String? id, 
      String? addressLine,}){
    _id = id;
    _addressLine = addressLine;
}

  CitiesAddress.fromJson(dynamic json) {
    _id = json['id'];
    _addressLine = json['addressLine'];
  }
  String? _id;
  String? _addressLine;
  CitiesAddress copyWith({  String? id,
  String? addressLine,
}) => CitiesAddress(  id: id ?? _id,
  addressLine: addressLine ?? _addressLine,
);
  @override
  String? get id => _id;

  @override
  String? get addressLine => _addressLine;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['addressLine'] = _addressLine;
    return map;
  }

}