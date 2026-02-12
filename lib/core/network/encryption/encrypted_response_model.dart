import 'package:json_annotation/json_annotation.dart';

part 'encrypted_response_model.g.dart';

/// Wrapper model for encrypted API responses
/// This model represents the structure of encrypted responses from the backend
@JsonSerializable()
class EncryptedResponseModel {
  /// Indicates if the API call was successful
  final bool success;

  /// Message from the server (usually plain text)
  final String message;

  /// Encrypted payload containing the actual response data
  final String data;

  /// Timestamp of the response
  final String timestamp;

  EncryptedResponseModel({
    required this.success,
    required this.message,
    required this.data,
    required this.timestamp,
  });

  factory EncryptedResponseModel.fromJson(Map<String, dynamic> json) =>
      _$EncryptedResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$EncryptedResponseModelToJson(this);

  /// Decrypts the response data using the provided encryption service
  /// 
  /// [encryptionService] - Service to handle decryption
  /// Returns the decrypted data as a Map
  Map<String, dynamic> getDecryptedData(dynamic encryptionService) {
    try {
      return encryptionService.decryptJson(data);
    } catch (e) {
      throw DecryptionException('Failed to decrypt response data: $e');
    }
  }

  /// Decrypts the response data and returns it as a list
  /// 
  /// [encryptionService] - Service to handle decryption
  /// Returns the decrypted data as a List
  List<dynamic> getDecryptedDataAsList(dynamic encryptionService) {
    try {
      final decryptedData = encryptionService.decryptJson(data);
      if (decryptedData.containsKey('data') && decryptedData['data'] is List) {
        return decryptedData['data'] as List<dynamic>;
      }
      throw DecryptionException('Decrypted data does not contain a list');
    } catch (e) {
      throw DecryptionException('Failed to decrypt response data as list: $e');
    }
  }

  /// Decrypts the response data and returns it as a specific model type
  /// 
  /// [T] - The type of model to deserialize to
  /// [encryptionService] - Service to handle decryption
  /// [fromJson] - Function to create the model from JSON
  T getDecryptedDataAs<T>(
    dynamic encryptionService,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    try {
      final decryptedData = getDecryptedData(encryptionService);
      return fromJson(decryptedData);
    } catch (e) {
      throw DecryptionException('Failed to deserialize decrypted data: $e');
    }
  }

  /// Checks if the response indicates success
  bool get isSuccess => success;

  /// Gets the error message if the response indicates failure
  String? get errorMessage => isSuccess ? null : message;

  @override
  String toString() => 'EncryptedResponseModel(success: $success, message: $message, data: $data, timestamp: $timestamp)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is EncryptedResponseModel &&
        other.success == success &&
        other.message == message &&
        other.data == data &&
        other.timestamp == timestamp;
  }

  @override
  int get hashCode => success.hashCode ^
        message.hashCode ^
        data.hashCode ^
        timestamp.hashCode;
}

/// Exception thrown when response decryption fails
class DecryptionException implements Exception {
  final String message;

  DecryptionException(this.message);

  @override
  String toString() => 'DecryptionException: $message';
}
