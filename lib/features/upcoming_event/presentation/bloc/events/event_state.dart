part of 'event_bloc.dart';

abstract class EventState extends Equatable {
  const EventState();

  @override
  List<Object> get props => [];
}

class EventInitial extends EventState {}

class EventLoading extends EventState {}

class EventPastLoaded extends EventState {
  final List<EventEntity> pastEvents;
  final bool hasReachedMax;
  final bool isLoadingMore;

  const EventPastLoaded({
    required this.pastEvents,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
  });

  EventPastLoaded copyWith({
    List<EventEntity>? pastEvents,
    bool? hasReachedMax,
    bool? isLoadingMore,
  })=> EventPastLoaded(
      pastEvents: pastEvents ?? this.pastEvents,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );

  @override
  List<Object> get props => [
    pastEvents,
    hasReachedMax,
    isLoadingMore,
  ];
}

class EventUpComingLoaded extends EventState {
  final List<EventEntity> upcomingEvents;
  final bool hasReachedMax;
  final bool isLoadingMore;

  const EventUpComingLoaded({
    required this.upcomingEvents,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
  });

  EventUpComingLoaded copyWith({
    List<EventEntity>? upcomingEvents,
    bool? hasReachedMax,
    bool? isLoadingMore,
  })=> EventUpComingLoaded(
      upcomingEvents: upcomingEvents ?? this.upcomingEvents,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );

  @override
  List<Object> get props => [
    upcomingEvents,
    hasReachedMax,
    isLoadingMore,
  ];
}


class EventFailure extends EventState {
  final String message;

  const EventFailure(this.message);

  @override
  List<Object> get props => [message];
}