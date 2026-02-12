class MarketPlaceGetAllRequestModel {
  MarketPlaceGetAllRequestModel({
      this.page, 
      this.limit, 
      this.status, 
      this.serviceCategoryIds,
      this.customerId,
      this.search});

  MarketPlaceGetAllRequestModel.fromJson(dynamic json) {
    page = json['page'];
    limit = json['limit'];
    status = json['status'] != null ? json['status'].cast<String>() : [];
    serviceCategoryIds = json['serviceCategoryIds'];
    customerId = json['customerId'];
    search = json['search'];

  }
  int? page;
  int? limit;
  List<String>? status;
  String? serviceCategoryIds;
  String? customerId;
  String? search;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page'] = page;
    map['limit'] = limit;
    map['status'] = status;
    map['serviceCategoryIds'] = serviceCategoryIds;
    map['customerId'] = customerId;
    map['search'] = search;
    map.removeWhere((key, value) => value == null);
    return map;
  }

}