part of 'winner_bloc.dart';

abstract class WinnerEvent extends Equatable {
  const WinnerEvent();
  @override
  List<Object> get props => [];
}

class WinnerInitialFetched extends WinnerEvent {
  final String eventId;
  const WinnerInitialFetched(this.eventId);
  @override
  List<Object> get props => [eventId];
}

class MoreWinnerFetched extends WinnerEvent {
  final String eventId;
  const MoreWinnerFetched(this.eventId);
  @override
  List<Object> get props => [eventId];
}

class WinnerRefreshFetched extends WinnerEvent {
  final String eventId;
  const WinnerRefreshFetched(this.eventId);
  @override
  List<Object> get props => [eventId];
}
