import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/rewards_history_entity.dart';
import '../../domain/usecases/get_rewards_history_usecase.dart';

part 'my_rewards_event.dart';
part 'my_rewards_state.dart';

class MyRewardsBloc extends Bloc<MyRewardsEvent, MyRewardsState> {
  final GetRewardsHistoryUseCase getRewardsHistoryUseCase;

  MyRewardsBloc({required this.getRewardsHistoryUseCase}) : super(MyRewardsInitial()) {
    on<LoadRewardsHistory>(_onLoadRewardsHistory);
    on<LoadMoreRewardsHistory>(_onLoadMoreRewardsHistory);
  }

  Future<void> _onLoadRewardsHistory(
    LoadRewardsHistory event,
    Emitter<MyRewardsState> emit,
  ) async {
    emit(MyRewardsLoading());
    
    final result = await getRewardsHistoryUseCase(
      page: event.page,
      limit: event.limit,
    );

    result.fold(
      (failure) => emit(MyRewardsError(failure.message)),
      (rewardsHistory) => emit(MyRewardsLoaded(
        rewardsHistory: rewardsHistory,
        hasReachedMax: rewardsHistory.items.length < event.limit,
      )),
    );
  }

  Future<void> _onLoadMoreRewardsHistory(
    LoadMoreRewardsHistory event,
    Emitter<MyRewardsState> emit,
  ) async {
    if (state is MyRewardsLoaded) {
      final currentState = state as MyRewardsLoaded;
      
      if (currentState.hasReachedMax) return;
      
      emit(MyRewardsLoadingMore(
        rewardsHistory: currentState.rewardsHistory,
        hasReachedMax: currentState.hasReachedMax,
      ));

      final result = await getRewardsHistoryUseCase(
        page: event.page,
        limit: event.limit,
      );

      result.fold(
        (failure) => emit(MyRewardsError(failure.message)),
        (newRewardsHistory) {
          final allItems = [
            ...currentState.rewardsHistory.items,
            ...newRewardsHistory.items,
          ];
          
          final updatedRewardsHistory = RewardsHistoryEntity(
            items: allItems,
            count: newRewardsHistory.count,
          );

          emit(MyRewardsLoaded(
            rewardsHistory: updatedRewardsHistory,
            hasReachedMax: newRewardsHistory.items.length < event.limit,
          ));
        },
      );
    }
  }
}
