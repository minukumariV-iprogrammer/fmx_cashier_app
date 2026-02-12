class GetStoreWithPromotionsRequestModel {
  GetStoreWithPromotionsRequestModel({
      this.page, 
      this.limit, 
      this.groupBy, 
      this.isFavorite, 
      this.type, 
      this.categoryIds,
      this.search,
      this.sortBy
  });

  GetStoreWithPromotionsRequestModel.fromJson(dynamic json) {
    page = json['page'];
    limit = json['limit'];
    groupBy = json['groupBy'];
    isFavorite = json['isFavorite'];
    type = json['type'] != null ? json['type'].cast<String>() : [];
    categoryIds = json['categoryIds'] != null ? json['categoryIds'].cast<int>() : [];
    search = json['search'];
    sortBy = json['sortBy'];

  }
  int? page;
  int? limit;
  String? groupBy;
  bool? isFavorite;
  List<String>? type;
  List<int>? categoryIds;
  String? search;
  String? sortBy;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page'] = page;
    map['limit'] = limit;
    map['groupBy'] = groupBy;
    map['isFavorite'] = isFavorite;
    map['type'] = type;
    map['categoryIds'] = categoryIds;
    map['search'] = search;
    map['sortBy'] = sortBy;
    map.removeWhere((key, value) => value == null);
    return map;
  }

}