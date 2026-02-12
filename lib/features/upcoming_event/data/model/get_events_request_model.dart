class GetEventsRequestModel {
  GetEventsRequestModel({
      this.page, 
      this.limit,
      this.status
    });

  GetEventsRequestModel.fromJson(dynamic json) {
    page = json['page'];
    limit = json['limit'];
    status = json['status'];

  }
  num? page;
  num? limit;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page'] = page;
    map['limit'] = limit;
    map['status'] = status;
    return map;
  }

}