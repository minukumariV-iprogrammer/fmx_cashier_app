class AppInitRequestModel {
  AppInitRequestModel({
      this.platform, 
      this.currentVersion,});

  AppInitRequestModel.fromJson(dynamic json) {
    platform = json['platform'];
    currentVersion = json['currentVersion'];
  }
  String? platform;
  String? currentVersion;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['platform'] = platform;
    map['currentVersion'] = currentVersion;
    return map;
  }

}