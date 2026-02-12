class GetPromotionsDetailsResponseModel {
  GetPromotionsDetailsResponseModel({
    this.success,
    this.message,
    this.data,});

  GetPromotionsDetailsResponseModel.fromJson(dynamic json) {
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
    this.uniqueId,
    this.isFavorite, // Added to constructor
    this.name,
    this.description,
    this.startDate,
    this.endDate,
    this.type,
    this.extraFaydaCoins,
    this.store,
    this.category,
    this.mrpValue,
    this.offerPriceValue,
    this.cashbackType,
    this.cashbackValue,
    this.discountPercentage,
    this.finalPrice,
    this.giftVoutcher,
    this.productImages,
    this.tncFileUrl,
    this.howToRedeemterms,
    this.cityId,
    this.soldOut,
    this.status,});

  Data.fromJson(dynamic json) {
    id = json['id'];
    uniqueId = json['uniqueId'];
    isFavorite = json['isFavorite'];
    name = json['name'];
    description = json['description'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    type = json['type'];
    extraFaydaCoins = json['extraFaydaCoins'];
    store = json['store'] != null ? Store.fromJson(json['store']) : null;
    category = json['category'] != null ? Category.fromJson(json['category']) : null;
    mrpValue = json['mrpValue'];
    offerPriceValue = json['offerPriceValue'];
    cashbackType = json['cashbackType'];
    cashbackValue = json['cashbackValue'];
    discountPercentage = json['discountPercentage'];
    finalPrice = json['finalPrice'];
    giftVoutcher = json['giftVoutcher'];
    productImages = json['productImages'] != null ? json['productImages'].cast<String>() : [];
    tncFileUrl = json['tncFileUrl'];
    howToRedeemterms = json['howToRedeemterms'];
    cityId = json['cityId'];
    soldOut = json['soldOut'];
    status = json['status'];
  }
  String? id;
  String? uniqueId;
  String? name;
  String? description;
  String? startDate;
  String? endDate;
  String? type;
  num? extraFaydaCoins;
  Store? store;
  Category? category;
  num? mrpValue;
  num? offerPriceValue;
  String? cashbackType;
  num? cashbackValue;
  num? discountPercentage;
  num? finalPrice;
  num? giftVoutcher;
  List<String>? productImages;
  String? tncFileUrl;
  String? howToRedeemterms;
  String? cityId;
  String? status;
  bool? soldOut;
  bool? isFavorite; // Added property declaration

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['uniqueId'] = uniqueId;
    map['isFavorite'] = isFavorite;
    map['name'] = name;
    map['description'] = description;
    map['startDate'] = startDate;
    map['endDate'] = endDate;
    map['type'] = type;
    map['extraFaydaCoins'] = extraFaydaCoins;
    if (store != null) {
      map['store'] = store?.toJson();
    }
    if (category != null) {
      map['category'] = category?.toJson();
    }
    map['mrpValue'] = mrpValue;
    map['offerPriceValue'] = offerPriceValue;
    map['cashbackType'] = cashbackType;
    map['cashbackValue'] = cashbackValue;
    map['discountPercentage'] = discountPercentage;
    map['finalPrice'] = finalPrice;
    map['giftVoutcher'] = giftVoutcher;
    map['productImages'] = productImages;
    map['tncFileUrl'] = tncFileUrl;
    map['howToRedeemterms'] = howToRedeemterms;
    map['cityId'] = cityId;
    map['soldOut'] = soldOut;
    map['status'] = status;
    return map;
  }

}

class Category {
  Category({
    this.id,
    this.name,});

  Category.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }
  String? id;
  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    return map;
  }

}

class Store {
  Store({
    this.id,
    this.storeName,
    this.storeLogo,
    });

  Store.fromJson(dynamic json) {
    id = json['id'];
    storeName = json['storeName'];
    storeLogo = json['storeLogo'];
  }
  String? id;
  String? storeName;
  String? storeLogo;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['storeName'] = storeName;
    map['storeLogo'] = storeLogo;
    return map;
  }

}