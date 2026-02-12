import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/winner_entity.dart';
import '../../../domain/usecase/get_winners.dart';

part 'winner_event.dart';
part 'winner_state.dart';

class WinnerBloc extends Bloc<WinnerEvent, WinnerState> {
  final GetWinners _getWinners;

  int _pageNumber = 1;
  static const int _pageSize = 10;

  WinnerBloc({required GetWinners getWinner})
      : _getWinners = getWinner,
        super(WinnerInitial()) {
    on<WinnerInitialFetched>(_onPastEventsInitialFetched);
    on<MoreWinnerFetched>(_onPastMoreEventsFetched);
    on<WinnerRefreshFetched>(_onWinnerRefreshFetched);
  }


  Future<void> _onPastEventsInitialFetched(WinnerInitialFetched event, Emitter<WinnerState> emit) async {
    emit(WinnerLoading());
    final result = await _getWinners(GetWinnerParams(eventId: event.eventId, page: _pageNumber));
    result.fold(
          (failure) => emit(WinnerFailure(failure.message)),
          (newPastEvents) {
        emit(WinnerLoaded(
          winnerList: newPastEvents,
          hasReachedMax: newPastEvents.length < _pageSize,
        ));
      },
    );
  }


  Future<void> _onPastMoreEventsFetched(MoreWinnerFetched event, Emitter<WinnerState> emit) async {
    if (state is WinnerLoaded) {
      final currentState = state as WinnerLoaded;
      if (currentState.hasReachedMax || currentState.isLoadingMore) return;

      emit(currentState.copyWith(isLoadingMore: true));
      _pageNumber++;

      try {
        final result = await _getWinners(GetWinnerParams(eventId: event.eventId, page: _pageNumber));
        result.fold(
              (failure) {
            _pageNumber--;
            emit(const WinnerFailure("Something went wrong"));
          },
              (newWinnerList) {
                emit(currentState.copyWith(
                  winnerList: List.of(currentState.winnerList)..addAll(newWinnerList),
                  hasReachedMax: newWinnerList.length < _pageSize,
                  isLoadingMore: false,
                ));
          },
        );
      } catch (e) {
        _pageNumber--;
        emit(const WinnerFailure("Something went wrong"));
      }
    }
  }

  Future<void> _onWinnerRefreshFetched(WinnerRefreshFetched event, Emitter<WinnerState> emit) async {
    // Reset pagination
    _pageNumber = 1;
    
    // Emit loading state
    emit(WinnerLoading());
    
    // Fetch fresh data
    final result = await _getWinners(GetWinnerParams(eventId: event.eventId, page: _pageNumber));
    result.fold(
      (failure) => emit(WinnerFailure(failure.message)),
      (newWinnerList) {
        emit(WinnerLoaded(
          winnerList: newWinnerList,
          hasReachedMax: newWinnerList.length < _pageSize,
        ));
      },
    );
  }
}