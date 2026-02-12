class ImageUploadPresignedRequest {
  String? key;

  ImageUploadPresignedRequest({this.key});

  ImageUploadPresignedRequest.fromJson(Map<String, dynamic> json) {
    key = json['key'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['key'] = key;
    return data;
  }
}