class QuestionEntity {
  final String questionText;
  final List<String> questionOptions;
  final String correctOption;
  final String correctAnswerInfo;

  QuestionEntity({
    required this.questionText,
    required this.questionOptions,
    required this.correctOption,
    required this.correctAnswerInfo
  });

  @override
  List<Object?> get props => [questionText, questionOptions, correctOption, correctAnswerInfo];
}