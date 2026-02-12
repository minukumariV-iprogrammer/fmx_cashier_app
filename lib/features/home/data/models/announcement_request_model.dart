class AnnouncementRequestModel {
  AnnouncementRequestModel({
      this.page, 
      this.limit, 
      this.isPromotionNull,});

  AnnouncementRequestModel.fromJson(dynamic json) {
    page = json['page'];
    limit = json['limit'];
    isPromotionNull = json['isPromotionNull'];
  }
  num? page;
  num? limit;
  bool? isPromotionNull;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page'] = page;
    map['limit'] = limit;
    map['isPromotionNull'] = isPromotionNull;
    return map;
  }

}