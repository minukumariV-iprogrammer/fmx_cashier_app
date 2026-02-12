class GetWinnerListRequestModel {
  GetWinnerListRequestModel({
      this.page,
      this.limit,
      this.luckyDrawConfigId,});

  GetWinnerListRequestModel.fromJson(dynamic json) {
    luckyDrawConfigId = json['luckyDrawConfigId'];
    page = json['page'];
    limit = json['limit'];
  }
  String? luckyDrawConfigId;
  int? page;
  int? limit;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['luckyDrawConfigId'] = luckyDrawConfigId;
    map['page'] = page;
    map['limit'] = limit;
    return map;
  }

}