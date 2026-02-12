import 'package:json_annotation/json_annotation.dart';

part 'encrypted_request_model.g.dart';

/// Wrapper model for encrypted API requests
/// This model wraps the actual request data in an encrypted payload
@JsonSerializable()
class EncryptedRequestModel {
  /// The encrypted payload containing the actual request data
  final String payload;

  EncryptedRequestModel({
    required this.payload,
  });

  factory EncryptedRequestModel.fromJson(Map<String, dynamic> json) =>
      _$EncryptedRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$EncryptedRequestModelToJson(this);

  /// Creates an encrypted request from a plain request object
  /// 
  /// [request] - The plain request object to encrypt
  /// [encryptionService] - Service to handle encryption
  factory EncryptedRequestModel.fromRequest(
    Map<String, dynamic> request,
    dynamic encryptionService,
  ) {
    final encryptedPayload = encryptionService.encryptJson(request);
    return EncryptedRequestModel(payload: encryptedPayload);
  }

  /// Creates an encrypted request from a JSON string
  /// 
  /// [jsonString] - The JSON string to encrypt
  /// [encryptionService] - Service to handle encryption
  factory EncryptedRequestModel.fromJsonString(
    String jsonString,
    dynamic encryptionService,
  ) {
    final encryptedPayload = encryptionService.encrypt(jsonString);
    return EncryptedRequestModel(payload: encryptedPayload);
  }

  @override
  String toString() {
    return 'EncryptedRequestModel(payload: $payload)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is EncryptedRequestModel && other.payload == payload;
  }

  @override
  int get hashCode => payload.hashCode;
}
