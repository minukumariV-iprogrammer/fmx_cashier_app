import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../upcoming_event/domain/entities/event_entity.dart';
import '../../../../upcoming_event/domain/usecase/get_events.dart';

part 'events_state.dart';

class EventsCubit extends Cubit<EventsState> {
  final GetEvents getUpcomingEvents;

  EventsCubit({required this.getUpcomingEvents}) : super(EventsInitial());

  Future<void> getEvents() async {
    // Don't emit loading if we're already in a success state with data
    // This prevents unnecessary loading states during refresh
    if (state is! EventsSuccessState) {
      emit(EventsLoadingState());
    }
    try {
      final result = await getUpcomingEvents(GetEventsParams(eventType: 'upcoming', page: 1));
      result.fold((failure) {
        emit(EventsErrorState());
      }, (success) {
        emit(EventsSuccessState(success));
      },);
    } catch (e) {
      emit(EventsErrorState());
    }
  }
}
