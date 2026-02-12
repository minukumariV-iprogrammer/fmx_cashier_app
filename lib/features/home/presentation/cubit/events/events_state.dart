part of 'events_cubit.dart';

@immutable
sealed class EventsState {}

final class EventsInitial extends EventsState {}

class EventsLoadingState extends EventsState {}

class EventsSuccessState extends EventsState {
  final List<EventEntity> upComingEvents;

  EventsSuccessState(this.upComingEvents);
}

class EventsErrorState extends EventsState {}
