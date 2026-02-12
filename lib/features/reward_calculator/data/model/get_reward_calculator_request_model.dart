class GetRewardCalculatorRequestModel {
  GetRewardCalculatorRequestModel({
      this.subCategoryId,
      this.mrp, 
      this.storeId,});

  GetRewardCalculatorRequestModel.fromJson(dynamic json) {
    subCategoryId = json['subCategoryId'];
    mrp = json['mrp'];
    storeId = json['storeId'];
  }
  num? subCategoryId;
  num? mrp;
  String? storeId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['subCategoryId'] = subCategoryId;
    map['mrp'] = mrp;
    map['storeId'] = storeId;
    return map;
  }

}