class RefreshTokenRequestModel {
  RefreshTokenRequestModel({
      this.portal, 
      this.refreshToken,});

  RefreshTokenRequestModel.fromJson(dynamic json) {
    portal = json['portal'];
    refreshToken = json['refreshToken'];
  }
  String? portal;
  String? refreshToken;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['portal'] = portal;
    map['refreshToken'] = refreshToken;
    return map;
  }

}