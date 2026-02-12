part of 'my_rewards_bloc.dart';

abstract class MyRewardsState extends Equatable {
  const MyRewardsState();

  @override
  List<Object> get props => [];
}

class MyRewardsInitial extends MyRewardsState {}

class MyRewardsLoading extends MyRewardsState {}

class MyRewardsLoadingMore extends MyRewardsState {
  final RewardsHistoryEntity rewardsHistory;
  final bool hasReachedMax;

  const MyRewardsLoadingMore({
    required this.rewardsHistory,
    required this.hasReachedMax,
  });

  @override
  List<Object> get props => [rewardsHistory, hasReachedMax];
}

class MyRewardsLoaded extends MyRewardsState {
  final RewardsHistoryEntity rewardsHistory;
  final bool hasReachedMax;

  const MyRewardsLoaded({
    required this.rewardsHistory,
    required this.hasReachedMax,
  });

  @override
  List<Object> get props => [rewardsHistory, hasReachedMax];
}

class MyRewardsError extends MyRewardsState {
  final String message;

  const MyRewardsError(this.message);

  @override
  List<Object> get props => [message];
}
