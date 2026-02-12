class GetFaydaStoreRequest {
  GetFaydaStoreRequest({
      this.page, 
      this.limit, 
      this.categoryId,
      this.search,
      this.onlyWithBeneficiary

  });

  GetFaydaStoreRequest.fromJson(dynamic json) {
    page = json['page'];
    limit = json['limit'];
    categoryId = json['categoryId'];
    search = json['search'];
    onlyWithBeneficiary = json['onlyWithBeneficiary'];

  }
  int? page;
  int? limit;
  String? categoryId;
  String? search;
  bool? onlyWithBeneficiary;


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page'] = page;
    map['limit'] = limit;
    map['categoryId'] = categoryId;
    map['search'] = search;
    map['onlyWithBeneficiary'] = onlyWithBeneficiary;
    map.removeWhere((key, value) => value == null);
    return map;
  }

}