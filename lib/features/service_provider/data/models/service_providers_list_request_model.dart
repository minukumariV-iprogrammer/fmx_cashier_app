class ServiceProvidersListRequestModel {
  ServiceProvidersListRequestModel({
      this.page, 
      this.limit, 
      this.serviceCategoryIds, 
      this.customerId,
      this.search,
      this.status,
      });

  ServiceProvidersListRequestModel.fromJson(dynamic json) {
    page = json['page'];
    limit = json['limit'];
    serviceCategoryIds = json['serviceCategoryIds'] != null ? json['serviceCategoryIds'].cast<String>() : [];
    customerId = json['customerId'];
    search = json['search'];
    status = json['status'];
  }
  String? page;
  String? limit;
  List<String>? serviceCategoryIds;
  String? customerId;
  String? search;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page'] = page;
    map['limit'] = limit;
    map['serviceCategoryIds'] = serviceCategoryIds;
    map['customerId'] = customerId;
    map['search'] = search;
    map['status'] = status;
    map.removeWhere((key, value) => value == null);
    return map;
  }

}