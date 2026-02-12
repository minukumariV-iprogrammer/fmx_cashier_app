/// success : true
/// message : "OTP sent successfully"
/// data : {"payload":{"payload":{"otpRequestId":"EKUI6ZS5KX"}}}

class SendOtpWalletResponseModel {
  SendOtpWalletResponseModel({
      this.success, 
      this.message, 
      this.data,});

  SendOtpWalletResponseModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  bool? success;
  String? message;
  Data? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

/// payload : {"payload":{"otpRequestId":"EKUI6ZS5KX"}}

class Data {
  Data({
      this.payload,});

  Data.fromJson(dynamic json) {
    payload = json['payload'] != null ? Payload.fromJson(json['payload']) : null;
  }
  Payload? payload;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (payload != null) {
      map['payload'] = payload?.toJson();
    }
    return map;
  }

}

/// payload : {"otpRequestId":"EKUI6ZS5KX"}

class Payload {
  Payload({
      this.innerPayload,});

  Payload.fromJson(dynamic json) {
    innerPayload = json['payload'] != null ? InnerPayload.fromJson(json['payload']) : null;
  }
  InnerPayload? innerPayload;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (innerPayload != null) {
      map['payload'] = innerPayload?.toJson();
    }
    return map;
  }

}

/// otpRequestId : "EKUI6ZS5KX"

class InnerPayload {
  InnerPayload({
      this.otpRequestId,});

  InnerPayload.fromJson(dynamic json) {
    otpRequestId = json['otpRequestId'];
  }
  String? otpRequestId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['otpRequestId'] = otpRequestId;
    return map;
  }

}