import '../../domain/entities/faq_entity.dart';

class FaqModel extends FaqEntity {
  final int id;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  const FaqModel({
    required this.id,
    required super.question,
    required super.answer,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FaqModel.fromJson(Map<String, dynamic> json) => FaqModel(
      id: json['id'] as int,
      question: json['question'] as String,
      answer: json['answer'] as String,
      isActive: json['isActive'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

  Map<String, dynamic> toJson() => {
      'id': id,
      'question': question,
      'answer': answer,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
}