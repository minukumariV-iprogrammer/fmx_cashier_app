part of 'winner_bloc.dart';

abstract class WinnerState extends Equatable {
  const WinnerState();

  @override
  List<Object> get props => [];
}

class WinnerInitial extends WinnerState {}

class WinnerLoading extends WinnerState {}

class WinnerLoaded extends WinnerState {
  final List<WinnerEntity> winnerList;
  final bool hasReachedMax;
  final bool isLoadingMore;

  const WinnerLoaded({
    required this.winnerList,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
  });

  WinnerLoaded copyWith({
    List<WinnerEntity>? winnerList,
    bool? hasReachedMax,
    bool? isLoadingMore,
  })=> WinnerLoaded(
      winnerList: winnerList ?? this.winnerList,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );

  @override
  List<Object> get props => [
    winnerList,
    hasReachedMax,
    isLoadingMore,
  ];
}

class WinnerFailure extends WinnerState {
  final String message;

  const WinnerFailure(this.message);

  @override
  List<Object> get props => [message];
}