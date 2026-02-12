class PresignedUrlResponse {
  PresignedUrlResponse({
    bool? success,
    String? message,
    PresignedResponse? data,
    String? timestamp,}){
    _success = success;
    _message = message;
    _data = data;
    _timestamp = timestamp;
  }

  PresignedUrlResponse.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'];
    _data = json['data'] != null ? PresignedResponse.fromJson(json['data']) : null;
    _timestamp = json['timestamp'];
  }
  bool? _success;
  String? _message;
  PresignedResponse? _data;
  String? _timestamp;
  PresignedUrlResponse copyWith({  bool? success,
    String? message,
    PresignedResponse? data,
    String? timestamp,
  }) => PresignedUrlResponse(  success: success ?? _success,
    message: message ?? _message,
    data: data ?? _data,
    timestamp: timestamp ?? _timestamp,
  );
  bool? get success => _success;
  String? get message => _message;
  PresignedResponse? get data => _data;
  String? get timestamp => _timestamp;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    map['timestamp'] = _timestamp;
    return map;
  }

}

/// url : "https://nodejs-dev-project-assets.s3.ap-south-1.amazonaws.com/faydaMX/customer/my_file.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Content-Sha256=UNSIGNED-PAYLOAD&X-Amz-Credential=AKIAXBXKDH5EABC5WECU%2F20250618%2Fap-south-1%2Fs3%2Faws4_request&X-Amz-Date=20250618T094908Z&X-Amz-Expires=900&X-Amz-Signature=27620bc0cf5296aa603579becc4874015a6d7713d971be6ef7eb6d54a04958d1&X-Amz-SignedHeaders=host&x-amz-checksum-crc32=AAAAAA%3D%3D&x-amz-sdk-checksum-algorithm=CRC32&x-id=PutObject"

class PresignedResponse {
  PresignedResponse({
    String? url,}){
    _url = url;
  }

  PresignedResponse.fromJson(dynamic json) {
    _url = json['url'];
  }
  String? _url;
  PresignedResponse copyWith({  String? url,
  }) => PresignedResponse(  url: url ?? _url,
  );
  String? get url => _url;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['url'] = _url;
    return map;
  }

}

class ArrUploadUrl {
  ArrUploadUrl({
    String? url,
    String? extension,
    String? uploadURL,
  }) {
    _url = url;
    _extension = extension;
    _uploadURL = uploadURL;
  }

  ArrUploadUrl.fromJson(dynamic json) {
    _url = json['url'];
    _extension = json['extension'];
    _uploadURL = json['uploadURL'];
  }
  String? _url;
  String? _extension;
  String? _uploadURL;
  ArrUploadUrl copyWith({
    String? url,
    String? extension,
    String? uploadURL,
  }) =>
      ArrUploadUrl(
        url: url ?? _url,
        extension: extension ?? _extension,
        uploadURL: uploadURL ?? _uploadURL,
      );
  String? get url => _url;
  String? get extension => _extension;
  String? get uploadURL => _uploadURL;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['url'] = _url;
    map['extension'] = _extension;
    map['uploadURL'] = _uploadURL;
    return map;
  }
}
