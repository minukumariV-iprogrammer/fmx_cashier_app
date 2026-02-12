class AddFavoriteRequestModel {
  AddFavoriteRequestModel({
      this.promotionId,});

  AddFavoriteRequestModel.fromJson(dynamic json) {
    promotionId = json['promotionId'];
  }
  String? promotionId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['promotionId'] = promotionId;
    return map;
  }

}