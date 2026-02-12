import 'faq_model.dart';

class FaqResponseModel {
  final bool success;
  final String message;
  final List<FaqModel> data;

  FaqResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory FaqResponseModel.fromJson(Map<String, dynamic> json) => FaqResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List)
          .map((item) => FaqModel.fromJson(item as Map<String, dynamic>))
          .toList(),
    );

  Map<String, dynamic> toJson() => {
      'success': success,
      'message': message,
      'data': data.map((item) => item.toJson()).toList(),
    };
}