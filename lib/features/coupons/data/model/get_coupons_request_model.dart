class GetCouponsRequestModel {
  GetCouponsRequestModel({
      this.filter, 
      this.page, 
      this.limit,});

  GetCouponsRequestModel.fromJson(dynamic json) {
    filter = json['filter'];
    page = json['page'];
    limit = json['limit'];
  }
  String? filter;
  num? page;
  num? limit;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['filter'] = filter;
    map['page'] = page;
    map['limit'] = limit;
    return map;
  }

}