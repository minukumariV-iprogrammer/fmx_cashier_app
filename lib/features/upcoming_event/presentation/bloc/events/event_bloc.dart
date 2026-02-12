import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/event_entity.dart';
import '../../../domain/usecase/get_events.dart';

part 'event_event.dart';
part 'event_state.dart';

class EventBloc extends Bloc<EventEvent, EventState> {
  final GetEvents _getEvents;

  int _pageNumber = 1;
  static const int _pageSize = 10;

  EventBloc({required GetEvents getEvents})
      : _getEvents = getEvents,
        super(EventInitial()) {
    on<PastEventsInitialFetched>(_onPastEventsInitialFetched);
    on<UpcomingEventsInitialFetched>(_onUpcomingEventsInitialFetched);
    on<PastMoreEventsFetched>(_onPastMoreEventsFetched);
    on<UpcomingMoreEventsFetched>(_onUpcomingMoreEventsFetched);
  }


  Future<void> _onPastEventsInitialFetched(PastEventsInitialFetched event, Emitter<EventState> emit) async {
    emit(EventLoading());
    final result = await _getEvents(GetEventsParams(eventType: 'past', page: _pageNumber));
    result.fold(
          (failure) => emit(EventFailure(failure.message)),
          (newPastEvents) {
        emit(EventPastLoaded(
          pastEvents: newPastEvents,
          hasReachedMax: newPastEvents.length < _pageSize,
        ));
      },
    );
  }

  Future<void> _onUpcomingEventsInitialFetched(UpcomingEventsInitialFetched event, Emitter<EventState> emit) async {
    emit(EventLoading());
    final result = await _getEvents(
        GetEventsParams(eventType: 'upcoming', page: _pageNumber));
    result.fold(
          (failure) => emit(EventFailure(failure.message)),
          (newUpcomingEvents) {
        emit(EventUpComingLoaded(
          upcomingEvents: newUpcomingEvents,
          hasReachedMax: newUpcomingEvents.length < _pageSize,
        ));
      },
    );
  }


  Future<void> _onPastMoreEventsFetched(PastMoreEventsFetched event, Emitter<EventState> emit) async {
    if (state is EventPastLoaded) {
      final currentState = state as EventPastLoaded;
      if (currentState.hasReachedMax || currentState.isLoadingMore) return;

      emit(currentState.copyWith(isLoadingMore: true));
      _pageNumber++;

      try {
        final result = await _getEvents(GetEventsParams(eventType: 'past', page: _pageNumber));
        result.fold(
              (failure) {
            _pageNumber--;
            emit(const EventFailure("Something went wrong"));
          },
              (newFaydaStoreList) {
                emit(currentState.copyWith(
                  pastEvents: List.of(currentState.pastEvents)..addAll(newFaydaStoreList),
                  hasReachedMax: newFaydaStoreList.length < _pageSize,
                  isLoadingMore: false,
                ));
          },
        );
      } catch (e) {
        _pageNumber--;
        emit(const EventFailure("Something went wrong"));
      }
    }
  }

  Future<void> _onUpcomingMoreEventsFetched(UpcomingMoreEventsFetched event, Emitter<EventState> emit) async {
    if (state is EventUpComingLoaded) {
      final currentState = state as EventUpComingLoaded;
      if (currentState.hasReachedMax || currentState.isLoadingMore) return;
      emit(currentState.copyWith(isLoadingMore: true));
      _pageNumber++;
      try {
        final result = await _getEvents(GetEventsParams(eventType: 'upcoming', page: _pageNumber));
        result.fold(
              (failure) {
            _pageNumber--;
            emit(const EventFailure("Something went wrong"));
            },
              (newFaydaStoreList) {
                emit(currentState.copyWith(
                  upcomingEvents: List.of(currentState.upcomingEvents)..addAll(newFaydaStoreList),
                  hasReachedMax: newFaydaStoreList.length < _pageSize,
                  isLoadingMore: false,
                ));
          }
          );
      } catch (e) {
        _pageNumber--;
        emit(const EventFailure("Something went wrong"));
      }
    }
  }
}