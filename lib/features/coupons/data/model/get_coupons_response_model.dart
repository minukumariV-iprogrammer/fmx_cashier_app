class GetCouponsResponseModel {
  GetCouponsResponseModel({
      this.success, 
      this.message, 
      this.data,});

  GetCouponsResponseModel.fromJson(dynamic json) {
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
      this.coupons, 
      this.summary,});

  Data.fromJson(dynamic json) {
    if (json['coupons'] != null) {
      coupons = [];
      json['coupons'].forEach((v) {
        coupons?.add(Coupons.fromJson(v));
      });
    }
    summary = json['summary'] != null ? Summary.fromJson(json['summary']) : null;
  }
  List<Coupons>? coupons;
  Summary? summary;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (coupons != null) {
      map['coupons'] = coupons?.map((v) => v.toJson()).toList();
    }
    if (summary != null) {
      map['summary'] = summary?.toJson();
    }
    return map;
  }

}

class Summary {
  Summary({
      this.totalCoupons, 
      this.wonCoupons, 
      this.unclaimedCoupons,});

  Summary.fromJson(dynamic json) {
    totalCoupons = json['totalCoupons'];
    wonCoupons = json['wonCoupons'];
    unclaimedCoupons = json['unclaimedCoupons'];
  }
  num? totalCoupons;
  num? wonCoupons;
  num? unclaimedCoupons;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalCoupons'] = totalCoupons;
    map['wonCoupons'] = wonCoupons;
    map['unclaimedCoupons'] = unclaimedCoupons;
    return map;
  }

}

class Coupons {
  Coupons({
      this.couponId, 
      this.couponCode, 
      this.transactionId,
      this.storeDisplayId,
      this.issuedDate, 
      this.storeName,
      this.storeId,
      this.storeAddress, 
      this.storeCity,
      this.isRedeemed,
       this.expiredOn
  });

  Coupons.fromJson(dynamic json) {
    couponId = json['coupon_id'];
    couponCode = json['coupon_code'];
    transactionId = json['transaction_id'];
    storeDisplayId = json['store_display_id'];
    issuedDate = json['issued_date'];
    storeName = json['store_name'];
    storeId = json['store_id'];
    storeAddress = json['store_address'];
    storeCity = json['store_city'];
    isRedeemed = json['is_redeemed'];
    expiredOn = json['expires_on'];
  }
  String? couponId;
  String? couponCode;
  String? transactionId;
  String? storeDisplayId;
  String? issuedDate;
  String? storeName;
  String? storeId;
  String? storeAddress;
  String? storeCity;
  bool? isRedeemed;
  String? expiredOn;
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['coupon_id'] = couponId;
    map['coupon_code'] = couponCode;
    map['transaction_id'] = transactionId;
    map['store_display_id'] = storeDisplayId;
    map['issued_date'] = issuedDate;
    map['store_name'] = storeName;
    map['store_id'] = storeId;
    map['store_address'] = storeAddress;
    map['store_city'] = storeCity;
    map['is_redeemed'] = isRedeemed;
    map['expires_on'] = expiredOn;
    return map;
  }

}