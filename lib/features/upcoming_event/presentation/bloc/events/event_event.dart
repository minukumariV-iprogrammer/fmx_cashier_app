part of 'event_bloc.dart';

abstract class EventEvent extends Equatable {
  const EventEvent();
  @override
  List<Object> get props => [];
}

class TabSwitched extends EventEvent {
  final int tabIndex;
  const TabSwitched(this.tabIndex);

  @override
  List<Object> get props => [tabIndex];
}

class PastEventsInitialFetched extends EventEvent {}

class UpcomingEventsInitialFetched extends EventEvent {}

class PastMoreEventsFetched extends EventEvent {}

class UpcomingMoreEventsFetched extends EventEvent {}