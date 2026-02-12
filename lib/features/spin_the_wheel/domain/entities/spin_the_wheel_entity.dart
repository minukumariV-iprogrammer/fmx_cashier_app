import 'question_entity.dart';
import 'wheel_item_entity.dart';

class SpinTheWheelEntity{
  final List<WheelItemEntity> items;
  final QuestionEntity question;
  final String status;

  SpinTheWheelEntity({
    required this.items,
    required this.question,
    required this.status,
  });

  List<Object?> get props => [items, question,status];
}