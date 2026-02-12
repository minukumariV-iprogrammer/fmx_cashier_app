class GetRewardCalculatorResponseModel {
  GetRewardCalculatorResponseModel({
      this.success, 
      this.message, 
      this.data,});

  GetRewardCalculatorResponseModel.fromJson(dynamic json) {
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
      this.giftVouchers,});

  Data.fromJson(dynamic json) {
    giftVouchers = json['giftVouchers'];
  }
  num? giftVouchers;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['giftVouchers'] = giftVouchers;
    return map;
  }

}