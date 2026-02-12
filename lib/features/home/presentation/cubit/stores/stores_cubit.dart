import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../deals/domain/entities/fayda_store_entity.dart';
import '../../../../deals/domain/usecases/get_fayda_stores.dart';

part 'stores_state.dart';

class StoresCubit extends Cubit<StoresState> {
  final GetFaydaStores getFaydaStores;
  int _pageNumber = 1;
  static const int _pageSize = 10;
  StoresCubit({required this.getFaydaStores}) : super(StoresInitial());
  
  /// Fetches stores from page 1. Called on initial load and city change.
  Future<void> getStores() async {
    _pageNumber = 1;
    emit(StoresLoadingState());

    try {
      final result = await getFaydaStores("all_id", _pageNumber,null,null);
      result.fold(
            (failure) {
          emit(const StoresErrorState("Failed to fetch stores."));
        },
            (newStores) {
          _pageNumber++;
          emit(StoresSuccessState(
            faydaStores: newStores,
            totalRecord: newStores[0].total ?? 0,
            hasReachedMax: newStores.length < _pageSize,
          ));
        },
      );
    } catch (e) {
      emit(const StoresErrorState("An unexpected error occurred."));
    }
  }

  Future<void> getMoreStores() async {
    if (state is StoresSuccessState) {
      final currentState = state as StoresSuccessState;
      if (currentState.hasReachedMax) return;

      try {
        final result = await getFaydaStores("all_id", _pageNumber,null,null);
        result.fold(
              (failure) {
          },
              (newStores) {
            _pageNumber++;
            emit(
              newStores.isEmpty
                  ? currentState.copyWith(hasReachedMax: true)
                  : currentState.copyWith(
                faydaStores: currentState.faydaStores + newStores,
                hasReachedMax: newStores.length < _pageSize,
              ),
            );
          },
        );
      } catch (e) {
        emit(const StoresErrorState("Something went wrong."));
      }
    }
  }
}