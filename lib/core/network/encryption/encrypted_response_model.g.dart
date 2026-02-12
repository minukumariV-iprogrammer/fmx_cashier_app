// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'encrypted_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EncryptedResponseModel _$EncryptedResponseModelFromJson(
  Map<String, dynamic> json,
) => EncryptedResponseModel(
  success: json['success'] as bool,
  message: json['message'] as String,
  data: json['data'] as String,
  timestamp: json['timestamp'] as String,
);

Map<String, dynamic> _$EncryptedResponseModelToJson(
  EncryptedResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
  'timestamp': instance.timestamp,
};
