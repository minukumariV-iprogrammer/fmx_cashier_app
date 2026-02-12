part of 'my_rewards_bloc.dart';

abstract class MyRewardsEvent extends Equatable {
  const MyRewardsEvent();

  @override
  List<Object> get props => [];
}

class LoadRewardsHistory extends MyRewardsEvent {
  final int page;
  final int limit;

  const LoadRewardsHistory({
    required this.page,
    required this.limit,
  });

  @override
  List<Object> get props => [page, limit];
}

class LoadMoreRewardsHistory extends MyRewardsEvent {
  final int page;
  final int limit;

  const LoadMoreRewardsHistory({
    required this.page,
    required this.limit,
  });

  @override
  List<Object> get props => [page, limit];
}
