class ClamePointsRequestModel {
  ClamePointsRequestModel({
      this.spinConfigurationId, 
      this.userId, 
      this.claimedPoints,});

  ClamePointsRequestModel.fromJson(dynamic json) {
    spinConfigurationId = json['spinConfigurationId'];
    userId = json['userId'];
    claimedPoints = json['claimedPoints'];
  }
  String? spinConfigurationId;
  String? userId;
  num? claimedPoints;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['spinConfigurationId'] = spinConfigurationId;
    map['userId'] = userId;
    map['claimedPoints'] = claimedPoints;
    return map;
  }

}