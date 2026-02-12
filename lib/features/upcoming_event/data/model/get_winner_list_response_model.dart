class GetWinnerListResponseModel {
  GetWinnerListResponseModel({
    this.success,
    this.message,
    this.data,
  });

  GetWinnerListResponseModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null
        ? WinnerPagination.fromJson(json['data'])
        : null;
  }

  bool? success;
  String? message;
  WinnerPagination? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data!.toJson();
    }
    return map;
  }
}



class WinnerPagination {
  List<Data>? data;
  int? page;
  int? limit;
  int? total;

  WinnerPagination({
    this.data,
    this.page,
    this.limit,
    this.total,
  });

  WinnerPagination.fromJson(dynamic json) {
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (data != null) {
      map['data'] = data!.map((v) => v.toJson()).toList();
    }
    map['page'] = page;
    map['limit'] = limit;
    map['total'] = total;
    return map;
  }
}



class Data {
  Data({
      this.couponId, 
      this.isRedeemed, 
      this.customerName,
      this.customerImage,
      this.isMyCoupon,
      this.storeName, 
      this.storeId, 
      this.customerId, 
      this.prizeConfig,});

  Data.fromJson(dynamic json) {
    couponId = json['couponId'];
    isRedeemed = json['isRedeemed'];
    customerName = json['customerName'];
    customerImage = json['customerImage'];
    isMyCoupon = json['isMyCoupon'];
    storeName = json['storeName'];
    storeId = json['storeId'];
    customerId = json['customerId'];
    prizeConfig = json['prizeConfig'] != null ? PrizeConfig.fromJson(json['prizeConfig']) : null;
  }
  String? couponId;
  num? isRedeemed;
  String? customerName;
  String? customerImage;
  bool? isMyCoupon;
  String? storeName;
  String? storeId;
  String? customerId;
  PrizeConfig? prizeConfig;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['couponId'] = couponId;
    map['isRedeemed'] = isRedeemed;
    map['customerName'] = customerName;
    map['customerImage'] = customerImage;
    map['isMyCoupon'] = isMyCoupon;
    map['storeName'] = storeName;
    map['storeId'] = storeId;
    map['customerId'] = customerId;
    if (prizeConfig != null) {
      map['prizeConfig'] = prizeConfig?.toJson();
    }
    return map;
  }

}

class PrizeConfig {
  PrizeConfig({
      this.position, 
      this.giftAmount, 
      this.giftDescription,});

  PrizeConfig.fromJson(dynamic json) {
    position = json['position'];
    giftAmount = json['giftAmount'];
    giftDescription = json['giftDescription'];
  }
  num? position;
  num? giftAmount;
  String? giftDescription;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['position'] = position;
    map['giftAmount'] = giftAmount;
    map['giftDescription'] = giftDescription;
    return map;
  }

}