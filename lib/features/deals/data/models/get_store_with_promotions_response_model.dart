class GetStoreWithPromotionsResponseModel {
  GetStoreWithPromotionsResponseModel({
      this.success, 
      this.message, 
      this.data,});

  GetStoreWithPromotionsResponseModel.fromJson(dynamic json) {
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
      this.store,
      this.promotions});

  Result.fromJson(dynamic json) {
    store = json['store'] != null ? Store.fromJson(json['store']) : null;
    if (json['promotions'] != null) {
      promotions = [];
      json['promotions'].forEach((v) {
        promotions?.add(Promotions.fromJson(v));
      });
    }
  }
  Store? store;
  List<Promotions>? promotions;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (store != null) {
      map['store'] = store?.toJson();
    }
    if (promotions != null) {
      map['promotions'] = promotions?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Store {
  Store({
      this.id, 
      this.name, 
      this.storeName,
      this.storeLogo,
      this.storeType, 
      this.openOn, 
      this.openingTime, 
      this.closingTime, 
      this.address, 
      this.status});

  Store.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    storeName = json['storeName'];
    storeLogo = json['storeLogo'];
    storeType = json['storeType'];
    openOn = json['openOn'] != null ? json['openOn'].cast<num>() : [];
    openingTime = json['openingTime'];
    closingTime = json['closingTime'];
    address = json['address'];
    status = json['status'];
  }
  String? id;
  String? name;
  String? storeName;
  String? storeLogo;
  num? storeType;
  List<num>? openOn;
  String? openingTime;
  String? closingTime;
  String? address;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['storeName'] = storeName;
    map['storeLogo'] = storeLogo;
    map['storeType'] = storeType;
    map['openOn'] = openOn;
    map['openingTime'] = openingTime;
    map['closingTime'] = closingTime;
    map['address'] = address;
    map['status'] = status;
    return map;
  }

}

class Promotions {
  Promotions({
      this.promotionId, 
      this.isFavorite, 
      this.uniqueId, 
      this.name, 
      this.cityId, 
      this.description, 
      this.startDate, 
      this.endDate, 
      this.type, 
      this.status, 
      this.extraFaydaCoins, 
      this.offerPriceValue, 
      this.mrpValue, 
      this.cashbackType, 
      this.cashbackValue,
      this.discountPercentage,
      this.finalPrice, 
      this.giftVoutcher, 
      this.productImages,
      this.soldOut,
      this.isActive,});

  Promotions.fromJson(dynamic json) {
    promotionId = json['promotionId'];
    isFavorite = json['isFavorite'];
    uniqueId = json['uniqueId'];
    name = json['name'];
    cityId = json['cityId'];
    description = json['description'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    type = json['type'];
    status = json['status'];
    extraFaydaCoins = json['extraFaydaCoins'];
    offerPriceValue = json['offerPriceValue'];
    mrpValue = json['mrpValue'];
    cashbackType = json['cashbackType'];
    cashbackValue = json['cashbackValue'];
    discountPercentage = json['discountPercentage'];
    finalPrice = json['finalPrice'];
    giftVoutcher = json['giftVoutcher'];
    productImages = json['productImages'] != null ? json['productImages'].cast<String>() : [];
    isActive = json['isActive'];
    soldOut = json['soldOut'];

  }
  String? promotionId;
  bool? isFavorite;
  String? uniqueId;
  String? name;
  String? cityId;
  String? description;
  String? startDate;
  String? endDate;
  String? type;
  String? status;
  num? extraFaydaCoins;
  num? offerPriceValue;
  num? discountPercentage;
  num? mrpValue;
  String? cashbackType;
  num? cashbackValue;
  num? finalPrice;
  num? giftVoutcher;
  List<String>? productImages;
  bool? isActive;
  bool? soldOut;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['promotionId'] = promotionId;
    map['isFavorite'] = isFavorite;
    map['uniqueId'] = uniqueId;
    map['name'] = name;
    map['cityId'] = cityId;
    map['description'] = description;
    map['startDate'] = startDate;
    map['endDate'] = endDate;
    map['type'] = type;
    map['status'] = status;
    map['extraFaydaCoins'] = extraFaydaCoins;
    map['offerPriceValue'] = offerPriceValue;
    map['mrpValue'] = mrpValue;
    map['cashbackType'] = cashbackType;
    map['cashbackValue'] = cashbackValue;
    map['discountPercentage'] = discountPercentage;
    map['finalPrice'] = finalPrice;
    map['giftVoutcher'] = giftVoutcher;
    map['productImages'] = productImages;
    map['isActive'] = isActive;
    map['soldOut'] = soldOut;
    return map;
  }

}