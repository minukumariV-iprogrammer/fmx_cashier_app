class GetWalletResponseModel {
  GetWalletResponseModel({
      this.success, 
      this.message, 
      this.data,});

  GetWalletResponseModel.fromJson(dynamic json) {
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
      this.faydaCoupons,
      this.faydaCoins,
      this.lifetimeCash,
      this.currentLockedCoins,
      this.otbBalance,
      this.coinsExpiryDate,
  });

  Data.fromJson(dynamic json) {
    faydaCoupons = json['faydaCoupons'];
    faydaCoins = json['faydaCoins'];
    lifetimeCash = json['lifetimeCash'];
    currentLockedCoins = json['currentLockedCoins'];
    otbBalance = json['otbBalance'];
    coinsExpiryDate = json['coinsExpiryDate'] != null
        ? DateTime.parse(json['coinsExpiryDate'])
        : null;


  }
  num? faydaCoupons;
  num? faydaCoins;
  num? lifetimeCash;
  num? currentLockedCoins;
  num? otbBalance;
  DateTime? coinsExpiryDate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['faydaCoupons'] = faydaCoupons;
    map['faydaCoins'] = faydaCoins;
    map['lifetimeCash'] = lifetimeCash;
    map['currentLockedCoins'] = currentLockedCoins;
    map['otbBalance'] = otbBalance;
    map['coinsExpiryDate'] = coinsExpiryDate?.toIso8601String();
    return map;
  }

}