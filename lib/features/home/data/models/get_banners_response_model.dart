class GetBannersResponseModel {
  GetBannersResponseModel({
    this.success,
    this.message,
    this.data,
  });

  GetBannersResponseModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? BannersData.fromJson(json['data']) : null;
  }
  bool? success;
  String? message;
  BannersData? data;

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

class BannersData {
  BannersData({
    this.homeP1,
    this.homeP2,
    this.homeP3,
    this.dealP1,
    this.faydaStoreP1,
    this.serviceProviderP1,
    this.classifiedAdsP1,
    this.marketplaceP1,
  });

  BannersData.fromJson(dynamic json) {
    homeP1 = json['home-p1'] != null ? json['home-p1'].cast<String>() : [];
    homeP2 = json['home-p2'] != null ? json['home-p2'].cast<String>() : [];
    homeP3 = json['home-p3'] != null ? json['home-p3'].cast<String>() : [];
    dealP1 = json['deal-p1'] != null ? json['deal-p1'].cast<String>() : [];
    faydaStoreP1 = json['fayda-store-p1'] != null ? json['fayda-store-p1'].cast<String>() : [];
    serviceProviderP1 = json['service-provider-p1'] != null ? json['service-provider-p1'].cast<String>() : [];
    classifiedAdsP1 = json['classified-ads-p1'] != null ? json['classified-ads-p1'].cast<String>() : [];
    marketplaceP1 = json['marketplace-p1'] != null ? json['marketplace-p1'].cast<String>() : [];
  }

  List<String>? homeP1;
  List<String>? homeP2;
  List<String>? homeP3;
  List<String>? dealP1;
  List<String>? faydaStoreP1;
  List<String>? serviceProviderP1;
  List<String>? classifiedAdsP1;
  List<String>? marketplaceP1;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['home-p1'] = homeP1;
    map['home-p2'] = homeP2;
    map['home-p3'] = homeP3;
    map['deal-p1'] = dealP1;
    map['fayda-store-p1'] = faydaStoreP1;
    map['service-provider-p1'] = serviceProviderP1;
    map['classified-ads-p1'] = classifiedAdsP1;
    map['marketplace-p1'] = marketplaceP1;
    return map;
  }
}