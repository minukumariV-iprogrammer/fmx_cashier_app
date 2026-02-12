import 'spin_response_model.dart';

class SpinTheWheelModel {
  List<WheelItems>? wheelItems;
  String? questionText;
  List<String>? questionOptions;
  String? correctOption;
  String? correctAnswerInfo;
  String? status;

  SpinTheWheelModel({
    this.wheelItems,
    this.questionText,
    this.questionOptions,
    this.correctOption,
    this.correctAnswerInfo,
    this.status,
  });
}