import 'market_place_get_all_response_model.dart';

class MarketPlaceDetailsResponseModel {
  MarketPlaceDetailsResponseModel({
      this.success, 
      this.message, 
      this.data,});

  MarketPlaceDetailsResponseModel.fromJson(dynamic json) {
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
      this.id, 
      this.customerId, 
      this.phone, 
      this.alternatePhone, 
      this.sellingPrice, 
      this.name, 
      this.title,
      this.images,
      this.description, 
      this.categoryId,
      this.category,
      this.address,
      this.whatsAppNo, 
      this.email, 
      this.status, 
      this.stateId, 
      this.zipCode, 
      this.cityId, 
      this.cityName, 
      this.uniqueId, 
      this.adsStartDate, 
      this.adsEndDate,});

  Data.fromJson(dynamic json) {
    id = json['id'];
    customerId = json['customerId'];
    phone = json['phone'];
    alternatePhone = json['alternatePhone'];
    sellingPrice = json['sellingPrice'];
    name = json['name'];
    title = json['title'];
    images = json['images'] != null ? json['images'].cast<String>() : [];
    description = json['description'];
    categoryId = json['categoryId'];
    category = json['category'] != null ? Category.fromJson(json['category']) : null;
    address = json['address'];
    whatsAppNo = json['whatsAppNo'];
    email = json['email'];
    status = json['status'];
    stateId = json['stateId'];
    zipCode = json['zipCode'];
    cityId = json['cityId'];
    cityName = json['cityName'];
    uniqueId = json['uniqueId'];
    adsStartDate = json['adsStartDate'];
    adsEndDate = json['adsEndDate'];
  }
  String? id;
  String? customerId;
  String? phone;
  String? alternatePhone;
  int? sellingPrice;
  dynamic name;
  String? title;
  List<String>? images;
  String? description;
  String? categoryId;
  Category? category;
  String? address;
  String? whatsAppNo;
  dynamic email;
  String? status;
  int? stateId;
  String? zipCode;
  String? cityId;
  String? cityName;
  String? uniqueId;
  String? adsStartDate;
  String? adsEndDate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['customerId'] = customerId;
    map['phone'] = phone;
    map['alternatePhone'] = alternatePhone;
    map['sellingPrice'] = sellingPrice;
    map['name'] = name;
    map['title'] = title;
    map['images'] = images;
    map['description'] = description;
    map['categoryId'] = categoryId;
    if (category != null) {
      map['category'] = category?.toJson();
    }
    map['address'] = address;
    map['whatsAppNo'] = whatsAppNo;
    map['email'] = email;
    map['status'] = status;
    map['stateId'] = stateId;
    map['zipCode'] = zipCode;
    map['cityId'] = cityId;
    map['cityName'] = cityName;
    map['uniqueId'] = uniqueId;
    map['adsStartDate'] = adsStartDate;
    map['adsEndDate'] = adsEndDate;
    return map;
  }

}