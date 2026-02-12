part of 'spin_wheel_bloc.dart';

abstract class SpinWheelState extends Equatable {
  const SpinWheelState();

  @override
  List<Object?> get props => [];
}

class SpinWheelInitial extends SpinWheelState {}

class SpinWheelLoading extends SpinWheelState {}

/// The main state when the wheel is ready or in motion.
class SpinWheelLoaded extends SpinWheelState {
  final SpinTheWheelEntity items;
  final QuestionEntity questionEntity;
  final WheelItemEntity? determinedWinner;
  final int? winnerIndex;
  final bool isSpinning;
  final bool showWinnerAnimation;
  final num?  totalBudget;
  final num?  usedBudget;
  final String? status;

  const SpinWheelLoaded({
    required this.items,
    required this.questionEntity,
    this.determinedWinner,
    this.winnerIndex,
    this.isSpinning = false,
    this.showWinnerAnimation = false,
    this.totalBudget,
    this.usedBudget,
    this.status,
  });

  SpinWheelLoaded copyWith({
    SpinTheWheelEntity? items,
    QuestionEntity? questionEntity,
    WheelItemEntity? determinedWinner,
    int? winnerIndex,
    bool? isSpinning,
    bool? showWinnerAnimation,
    num?  totalBudget,
    num?  usedBudget,
    String? status,
  }) => SpinWheelLoaded(
      items: items ?? this.items,
      questionEntity: questionEntity ?? this.questionEntity,
      determinedWinner: determinedWinner,
      winnerIndex: winnerIndex,
      isSpinning: isSpinning ?? this.isSpinning,
      showWinnerAnimation: showWinnerAnimation ?? this.showWinnerAnimation,
      totalBudget: totalBudget,
      usedBudget: usedBudget,
      status: status,
    );

  @override
  List<Object?> get props => [
    items,
    questionEntity,
    determinedWinner,
    winnerIndex,
    isSpinning,
    showWinnerAnimation,
    totalBudget,
    usedBudget,
    status,
  ];
}

/// State to explicitly show the question dialog.
class SpinWheelShowQuestion extends SpinWheelState {
  final QuestionEntity question;
  final String pointsEarned;
  const SpinWheelShowQuestion(this.question,this.pointsEarned);
  @override
  List<Object> get props => [question,pointsEarned];
}

/// State when a prize has been won and needs to be displayed.
class SpinWheelShowPrize extends SpinWheelState {
  final PrizeEntity prize;
  const SpinWheelShowPrize(this.prize);
  @override
  List<Object> get props => [prize];
}

/// State when the user skips the wheel entirely.
class SpinWheelSkipped extends SpinWheelState {}

/// State for handling errors.
class SpinWheelError extends SpinWheelState {
  final String message;
  const SpinWheelError(this.message);
  @override
  List<Object> get props => [message];
}
/// State for when the user wins nothing and should be shown a message.
class SpinWheelShowBetterLuck extends SpinWheelState {}