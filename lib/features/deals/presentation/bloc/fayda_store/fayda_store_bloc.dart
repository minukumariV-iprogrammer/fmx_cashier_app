import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/fayda_store_entity.dart';
import '../../../domain/entities/store_details_entity.dart';
import '../../../domain/usecases/get_fayda_stores.dart';
import '../../../domain/usecases/get_stores_details.dart';

part 'fayda_store_event.dart';
part 'fayda_store_state.dart';

class FaydaStoreBloc extends Bloc<FaydaStoreEvent, FaydaStoreState> {
  final GetStoresDetails getStoresDetailsUseCase;
  final GetFaydaStores getFaydaStoresUseCase;

  int _pageNumber = 1;
  static const int _pageSize = 10;

  FaydaStoreBloc({
    required this.getStoresDetailsUseCase,
    required this.getFaydaStoresUseCase,
  }) : super(const FaydaStoreInitial()) {
    on<FetchFaydaStoreList>(_fetchFaydaStores);
    on<FetchMoreFaydaStoreList>(_fetchMoreFaydaStores);
    on<FetchStoreDetails>(_fetchStoreDetails);
    on<SelectCategoryFilterEvent>(_selectCategoryFilter);
    on<ClearSearchStoreEvent>(_onClearStore);
    on<ClearFaydaSearchStoreEvent>(_onClearFaydaStore);
  }
  Future<void> _fetchFaydaStores(FetchFaydaStoreList event, Emitter<FaydaStoreState> emit) async {
    emit(FaydaStoreLoadingState(selectedCategoryIndex: event.categoryIdIndex));
    try {
      final result = await getFaydaStoresUseCase(event.categoryId,_pageNumber,event.searchValue,null);
      result.fold(
            (failure) => emit(FaydaStoreError(
            failure.message,
            selectedCategoryIndex: event.categoryIdIndex,
        )),
            (faydaStores) => emit(FaydaStoreLoadedState(
            faydaStores: faydaStores,
            hasReachedMax: faydaStores.length < _pageSize,
            selectedCategoryIndex: event.categoryIdIndex
        )),
      );
    } catch (e) {
      emit(FaydaStoreError(
          e.toString(),
          selectedCategoryIndex: event.categoryIdIndex));
    }

  }
  Future<void> _fetchMoreFaydaStores(FetchMoreFaydaStoreList event, Emitter<FaydaStoreState> emit) async {
    if (state is FaydaStoreLoadedState) {
      final currentState = state as FaydaStoreLoadedState;
      if (currentState.hasReachedMax || currentState.isLoadingMore) return;

      emit(currentState.copyWith(isLoadingMore: true));
      _pageNumber++;

      try {
        final result = await getFaydaStoresUseCase(event.categoryId,_pageNumber,event.searchValue,null);
        result.fold(
              (failure) {
            _pageNumber--;
            emit(FaydaStoreError(
                failure.message,
                selectedCategoryIndex: event.categoryIdIndex
            ));
          },
              (newFaydaStoreList) {
            emit(currentState.copyWith(
              faydaStores: List.of(currentState.faydaStores)..addAll(newFaydaStoreList),
              hasReachedMax: newFaydaStoreList.length < _pageSize,
              isLoadingMore: false,
            ));
          },
        );
      } catch (e) {
        _pageNumber--;
        emit(FaydaStoreError(
            e.toString(),
            selectedCategoryIndex: event.categoryIdIndex
        ));
      }
    }
  }

  Future<void> _fetchStoreDetails(FetchStoreDetails event, Emitter<FaydaStoreState> emit) async {
    emit(const FaydaStoreLoadingState(selectedCategoryIndex: 0));
    try {
      final result = await getStoresDetailsUseCase(event.storeId);
      result.fold(
            (failure) => emit(FaydaStoreError(
            failure.message,
            selectedCategoryIndex: 0)),
            (sd) => emit(StoreDetailsLoadedState(
            storeDetails: sd,
            selectedCategoryIndex: 0)),
      );
    } catch (e) {
      emit(FaydaStoreError(
          e.toString(),
          selectedCategoryIndex: 0));
    }
  }

  Future<void> _selectCategoryFilter(SelectCategoryFilterEvent event, Emitter<FaydaStoreState> emit) async {
    _pageNumber = 1;
    add(FetchFaydaStoreList(event.categoryId,event.selectedCategoryIndex));
  }

  Future<void> _onClearStore(ClearSearchStoreEvent event, Emitter<FaydaStoreState> emit) async {
    emit(FaydaStoreLoadedState(faydaStores: const [],selectedCategoryIndex: event.selectedCategoryIndex));
  }

  FutureOr<void> _onClearFaydaStore(ClearFaydaSearchStoreEvent event, Emitter<FaydaStoreState> emit) {
    emit(const FaydaStoreLoadedState(faydaStores: [],selectedCategoryIndex: 0));
  }
}
