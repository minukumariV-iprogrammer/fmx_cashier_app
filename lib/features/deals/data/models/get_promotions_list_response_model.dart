class GetPromotionsListResponseModel {
  GetPromotionsListResponseModel({
      this.success, 
      this.message, 
      this.data,});

  GetPromotionsListResponseModel.fromJson(dynamic json) {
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
      this.result,});

  Data.fromJson(dynamic json) {
    if (json['result'] != null) {
      result = [];
      json['result'].forEach((v) {
        result?.add(Result.fromJson(v));
      });
    }
  }
  List<Result>? result;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (result != null) {
      map['result'] = result?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Result {
  Result({
      this.id, 
      this.uniqueId, 
      this.name, 
      this.description, 
      this.startDate, 
      this.endDate, 
      this.type, 
      this.applicableTo, 
      this.extraFaydaCoins, 
      this.store, 
      this.mrpValue, 
      this.offerPriceValue, 
      this.cashbackType, 
      this.cashbackValue,
      this.discountPercentage,
      this.finalPrice, 
      this.giftVoutcher, 
      this.productImages, 
      this.cityId, 
      this.isActive,
      this.soldOut,
      this.isFavorite,});

  Result.fromJson(dynamic json) {
    id = json['id'];
    uniqueId = json['uniqueId'];
    name = json['name'];
    description = json['description'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    type = json['type'];
    applicableTo = json['applicableTo'];
    extraFaydaCoins = json['extraFaydaCoins'];
    store = json['store'] != null ? Store.fromJson(json['store']) : null;
    mrpValue = json['mrpValue'];
    offerPriceValue = json['offerPriceValue'];
    cashbackType = json['cashbackType'];
    cashbackValue = json['cashbackValue'];
    discountPercentage = json['discountPercentage'];
    finalPrice = json['finalPrice'];
    giftVoutcher = json['giftVoutcher'];
    productImages = json['productImages'] != null ? json['productImages'].cast<String>() : [];
    cityId = json['cityId'];
    isActive = json['isActive'];
    soldOut = json['soldOut'];
    isFavorite = json['isFavorite'];
  }
  String? id;
  String? uniqueId;
  String? name;
  String? description;
  String? startDate;
  String? endDate;
  String? type;
  String? applicableTo;
  num? extraFaydaCoins;
  Store? store;
  num? mrpValue;
  num? offerPriceValue;
  String? cashbackType;
  num? cashbackValue;
  num? discountPercentage;
  num? finalPrice;
  num? giftVoutcher;
  List<String>? productImages;
  String? cityId;
  bool? isActive;
  bool? soldOut;
  bool? isFavorite;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['uniqueId'] = uniqueId;
    map['name'] = name;
    map['description'] = description;
    map['startDate'] = startDate;
    map['endDate'] = endDate;
    map['type'] = type;
    map['applicableTo'] = applicableTo;
    map['extraFaydaCoins'] = extraFaydaCoins;
    if (store != null) {
      map['store'] = store?.toJson();
    }
    map['mrpValue'] = mrpValue;
    map['offerPriceValue'] = offerPriceValue;
    map['cashbackType'] = cashbackType;
    map['cashbackValue'] = cashbackValue;
    map['discountPercentage'] = discountPercentage;
    map['finalPrice'] = finalPrice;
    map['giftVoutcher'] = giftVoutcher;
    map['productImages'] = productImages;
    map['cityId'] = cityId;
    map['isActive'] = isActive;
    map['soldOut'] = soldOut;
    map['isFavorite'] = isFavorite;
    return map;
  }

}

class Store {
  Store({
      this.id, 
      this.storeName,});

  Store.fromJson(dynamic json) {
    id = json['id'];
    storeName = json['storeName'];
  }
  String? id;
  String? storeName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['storeName'] = storeName;
    return map;
  }

}