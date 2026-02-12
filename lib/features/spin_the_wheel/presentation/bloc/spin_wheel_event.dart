part of 'spin_wheel_bloc.dart';

abstract class SpinWheelEvent extends Equatable {
  const SpinWheelEvent();

  @override
  List<Object> get props => [];
}

/// Dispatched to load the initial wheel configuration and question data.
class LoadSpinWheelData extends SpinWheelEvent {}

/// Dispatched when the user taps the spin button.
class SpinWheelTapped extends SpinWheelEvent {}

/// Dispatched by the UI widget when the wheel animation physically stops.
class WheelSpinCompleted extends SpinWheelEvent {
  final WheelItemEntity landedItem;
  final int index;
  final QuestionEntity question;

  const WheelSpinCompleted(this.landedItem, this.index, this.question);

  @override
  List<Object> get props => [landedItem, index, question];
}

/// Dispatched when the user taps the "Next" button after the wheel stops.
class ProceedToQuestion extends SpinWheelEvent {}


/// Dispatched when a user submits an answer to a question.
class AnswerSubmitted extends SpinWheelEvent {
  final String coinsValue;
  final QuestionEntity question;
  final String selectedOptionId;

  const AnswerSubmitted({required this.coinsValue, required this.question, required this.selectedOptionId});

  @override
  List<Object> get props => [question, selectedOptionId];
}

/// Dispatched when the user decides to skip the wheel.
class SkipWheelTapped extends SpinWheelEvent {}

/// Dispatched when the prize dialog is dismissed by the user.
class PrizeDialogDismissed extends SpinWheelEvent {}
