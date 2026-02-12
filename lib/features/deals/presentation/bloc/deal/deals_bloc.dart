import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/constant.dart';
import '../../../domain/usecases/get_all_promotions.dart';
import '../../../domain/usecases/get_promotions_details.dart';
import '../../../domain/usecases/get_stores_details.dart';
import '../../../domain/usecases/get_stores_with_promotions.dart';
import 'deals_event.dart';
import 'deals_state.dart';

class DealBloc extends Bloc<DealEvent, DealState> {
  final GetAllPromotions getPromotionsUseCase;
  final GetPromotionsDetails getPromotionsDetailsUseCase;
  final GetStoresWithPromotions getStoresWithPromotionsUseCase;
  final GetStoresDetails getStoresDetailsUseCase;
  int _pageNumber = 1;
  static const int _pageSize = 10;

  DealBloc({
    required this.getPromotionsUseCase,
    required this.getPromotionsDetailsUseCase,
    required this.getStoresWithPromotionsUseCase,
    required this.getStoresDetailsUseCase,
  }) : super(const DealInitialState()) {
    on<SwitchMainTabEvent>(_switchMainTab);
    on<FetchStoreWithPromotionsList>(_fetchStoreWithPromotionsList);
    on<FetchMoreStoreWithPromotionsList>(_fetchMoreStoreWithPromotionsList);
    on<FetchStoreDetails>(_fetchStoreDetails);
    on<FetchPromotionsList>(_fetchPromotionsList);
    on<FetchMorePromotionsList>(_fetchMorePromotionsList);
    on<FetchPromotionDetails>(_fetchPromotionDetails);
    on<SwitchModuleTabEvent>(_switchModuleTab);
    on<SelectCategoryFilterEvent>(_selectCategoryFilter);
    on<ClearSearchProductEvent>(_onClearProduct);
    on<ClearSearchDealsEvent>(_onClearDeal);
    on<SelectSortByEvent>(_selectSortBy);
  }

  Future<void> _fetchStoreWithPromotionsList(FetchStoreWithPromotionsList event, Emitter<DealState> emit) async {
    emit(DealLoadingState(isStoreSelected: true, selectedCategoryIndex: event.categoryIdIndex, selectedModuleIndex: 0, selectedSortBy: state.selectedSortBy));
    try {
      final result = await getStoresWithPromotionsUseCase(event.moduleName,event.categoryId,_pageNumber,event.searchValue);
      result.fold(
            (failure) => emit(DealStoreError(
                failure.message,
                isStoreSelected: true,
                selectedCategoryIndex: event.categoryIdIndex,
                selectedModuleIndex: 0,
                selectedSortBy: state.selectedSortBy
            )),
            (storesList) => emit(DealStoreLoadedState(
                storesList: storesList,
                hasReachedMax: storesList.length < _pageSize,
                isStoreSelected: true,
                selectedCategoryIndex: event.categoryIdIndex,
                selectedModuleIndex: 0,
                selectedSortBy: state.selectedSortBy
            )),
      );
    } catch (e) {
      emit(DealStoreError(
          e.toString(),
          isStoreSelected: true,
          selectedCategoryIndex: event.categoryIdIndex,
          selectedModuleIndex: 0,
          selectedSortBy: state.selectedSortBy));
    }
  }

  Future<void> _fetchMoreStoreWithPromotionsList(FetchMoreStoreWithPromotionsList event, Emitter<DealState> emit) async {
    if (state is DealStoreLoadedState) {
      final currentState = state as DealStoreLoadedState;
      if (currentState.hasReachedMax || currentState.isLoadingMore) return;

      emit(currentState.copyWith(isLoadingMore: true));
      _pageNumber++;

      try {
        final result = await getStoresWithPromotionsUseCase(event.moduleName,event.categoryId,_pageNumber,event.searchValue);
        result.fold(
              (failure) {
            _pageNumber--;
            emit(DealStoreError(
                failure.message,
                isStoreSelected: true,
                selectedCategoryIndex: event.categoryIdIndex,
                selectedModuleIndex: 0,
                selectedSortBy: state.selectedSortBy
            ));
          },
              (newStoreList) {
            emit(currentState.copyWith(
              storesList: List.of(currentState.storesList)..addAll(newStoreList),
              hasReachedMax: newStoreList.length < _pageSize,
              isLoadingMore: false,
            ));
          },
        );
      } catch (e) {
        _pageNumber--;
        emit(DealStoreError(
            e.toString(),
            isStoreSelected: true,
            selectedCategoryIndex: event.categoryIdIndex,
            selectedModuleIndex: 0,
            selectedSortBy: state.selectedSortBy
        ));
      }
    }
  }

  Future<void> _fetchStoreDetails(FetchStoreDetails event, Emitter<DealState> emit) async {
    emit(DealLoadingState(isStoreSelected: true, selectedCategoryIndex: 0,
        selectedModuleIndex: 0, selectedSortBy: state.selectedSortBy));
    try {
      final result = await getStoresDetailsUseCase(event.storeId);
      result.fold(
            (failure) => emit(DealStoreError(
                failure.message,
                isStoreSelected: true,
                selectedCategoryIndex: 0,
                selectedModuleIndex: 0,
                selectedSortBy: state.selectedSortBy)),
            (sd) => emit(StoreDetailsLoadedState(
                storeDetails: sd,
                isStoreSelected: true,
                selectedCategoryIndex: 0,
                selectedModuleIndex: 0,
                selectedSortBy: state.selectedSortBy)),
      );
    } catch (e) {
      emit(DealStoreError(
          e.toString(),
          isStoreSelected: true,
          selectedCategoryIndex: 0,
          selectedModuleIndex: 0,
          selectedSortBy: state.selectedSortBy));
    }
  }

  Future<void> _fetchPromotionsList(FetchPromotionsList event, Emitter<DealState> emit) async {
    final sortBy = event.sortBy ?? state.selectedSortBy;
    emit(DealLoadingState(
        isStoreSelected: false,
        selectedCategoryIndex: event.categoryIdIndex,
        selectedModuleIndex: event.dealType == Constant.allDeals ? 0 : event.dealType == Constant.hotDeals ? 1 : event.dealType == Constant.shopNow ? 2 : 3,
        selectedSortBy: sortBy
    ));
    try {
      final result = await getPromotionsUseCase(event.moduleName,event.dealType, event.categoryId,_pageNumber,event.searchValue,event.isFavorite, sortBy);
      result.fold(
            (failure) => emit(DealStoreError(
                failure.message,
                isStoreSelected: false,
                selectedCategoryIndex: event.categoryIdIndex,
                selectedModuleIndex: event.dealType == Constant.allDeals ? 0 : event.dealType == Constant.hotDeals ? 1 : event.dealType == Constant.shopNow ? 2 : 3,
                selectedSortBy: sortBy
            )),
            (pl) => emit(PromotionsLoadedState(
                promotionsList: pl,
                hasReachedMax: pl.length < _pageSize,
                isStoreSelected: false,
                selectedCategoryIndex: event.categoryIdIndex,
                selectedModuleIndex: event.dealType == Constant.allDeals ? 0 : event.dealType == Constant.hotDeals ? 1 : event.dealType == Constant.shopNow ? 2 : 3,
                selectedSortBy: sortBy
            )),
      );
    } catch (e) {
      emit(DealStoreError(
          e.toString(),
          isStoreSelected: false,
          selectedCategoryIndex: event.categoryIdIndex,
          selectedModuleIndex: event.dealType == Constant.hotDeals ? 0 : event.dealType == Constant.shopNow ? 1 : 2,
          selectedSortBy: sortBy
      ));
    }

  }

  Future<void> _fetchMorePromotionsList(FetchMorePromotionsList event, Emitter<DealState> emit) async {
    if (state is PromotionsLoadedState) {
      final currentState = state as PromotionsLoadedState;
      if (currentState.hasReachedMax || currentState.isLoadingMore) return;

      emit(currentState.copyWith(isLoadingMore: true));
      _pageNumber++;

      final sortBy = event.sortBy ?? currentState.selectedSortBy;
      try {
        final result = await getPromotionsUseCase(event.moduleName,event.dealType,event.categoryId,_pageNumber,event.searchValue,event.isFavorite, sortBy);
        result.fold(
              (failure) {
            _pageNumber--;
            emit(DealStoreError(failure.message,isStoreSelected: false,
                selectedCategoryIndex: event.categoryIdIndex,
                selectedModuleIndex: event.dealType == Constant.hotDeals ? 0 : event.dealType == Constant.shopNow ? 1 : 2,
                selectedSortBy: sortBy
            ));
          },
              (npl) {
            emit(currentState.copyWith(
              promotionsList: List.of(currentState.promotionsList)..addAll(npl),
              hasReachedMax: npl.length < _pageSize,
              isLoadingMore: false,
              selectedSortBy: sortBy,
            ));
          },
        );
      } catch (e) {
        _pageNumber--;
        emit(DealStoreError(e.toString(),
            isStoreSelected: false,
            selectedCategoryIndex: event.categoryIdIndex,
            selectedModuleIndex: event.dealType == Constant.hotDeals ? 0 : event.dealType == Constant.shopNow ? 1 : 2,
            selectedSortBy: sortBy
        ));
      }
    }
  }

  Future<void> _fetchPromotionDetails(FetchPromotionDetails event, Emitter<DealState> emit) async {
    emit(DealLoadingState(isStoreSelected: false, selectedCategoryIndex: 0,
        selectedModuleIndex: 0, selectedSortBy: state.selectedSortBy));
    try {
      final result = await getPromotionsDetailsUseCase(event.storeId,event.promotionId);
      result.fold(
            (failure) => emit(DealStoreError(failure.message,isStoreSelected: false, selectedCategoryIndex: 0,
                selectedModuleIndex: 0, selectedSortBy: state.selectedSortBy)),
            (pd) => emit(PromotionsDetailsLoadedState(promotionsEntity: pd,isStoreSelected: false, selectedCategoryIndex: 0,
                selectedModuleIndex: 0, selectedSortBy: state.selectedSortBy)),
      );
    } catch (e) {
      emit(DealStoreError(e.toString(),isStoreSelected: false, selectedCategoryIndex: 0,
          selectedModuleIndex: 0, selectedSortBy: state.selectedSortBy));
    }
  }

  Future<void> _switchMainTab(SwitchMainTabEvent event, Emitter<DealState> emit) async {
    final sortBy = state.selectedSortBy;
    if(event.selectedModuleIndex != null){
      _pageNumber = 1;
      if(event.selectedModuleIndex == 0){
        add(FetchPromotionsList(Constant.products,Constant.allDeals,"all_id",0, sortBy: sortBy));
      }else if(event.selectedModuleIndex == 1){
        add(FetchPromotionsList(Constant.products,Constant.hotDeals,"all_id",0, sortBy: sortBy));
      }else if(event.selectedModuleIndex == 2){
        add(FetchPromotionsList(Constant.products,Constant.shopNow,"all_id",0, sortBy: sortBy));
      }else if(event.selectedModuleIndex == 3){
        add(FetchPromotionsList(Constant.products,Constant.newArrivals,"all_id",0, sortBy: sortBy));
      }
    }else{
      if(event.selectedIndex ==  0){
        _pageNumber = 1;
        add(FetchPromotionsList(Constant.products,Constant.allDeals,"all_id",0, sortBy: sortBy));

      }else{
        _pageNumber = 1;
        add(FetchStoreWithPromotionsList(Constant.store,"all_id",0));
      }
    }
  }

  FutureOr<void> _switchModuleTab(SwitchModuleTabEvent event, Emitter<DealState> emit) {
    final sortBy = state.selectedSortBy;
    if(event.selectedModuleIndex == 0){
      add(FetchPromotionsList(Constant.products,Constant.allDeals,"all_id",0, sortBy: sortBy));
    }else if(event.selectedModuleIndex == 1){
      add(FetchPromotionsList(Constant.products,Constant.hotDeals,"all_id",0, sortBy: sortBy));
    }else if(event.selectedModuleIndex == 2){
      add(FetchPromotionsList(Constant.products,Constant.shopNow,"all_id",0, sortBy: sortBy));
    }else if(event.selectedModuleIndex == 3){
      add(FetchPromotionsList(Constant.products,Constant.newArrivals,"all_id",0, sortBy: sortBy));
    }
  }

  FutureOr<void> _selectCategoryFilter(SelectCategoryFilterEvent event, Emitter<DealState> emit) {
    final sortBy = state.selectedSortBy;
    if(event.type == "stores"){
      _pageNumber = 1;
      add(FetchStoreWithPromotionsList(Constant.store,event.categoryId,event.selectedCategoryIndex));
    }else if(event.type == "promotions"){
      _pageNumber = 1;
      if(event.selectedModuleIndex == 0){
        add(FetchPromotionsList(Constant.products,Constant.allDeals,event.categoryId,event.selectedCategoryIndex, sortBy: sortBy));
      }else if(event.selectedModuleIndex == 1){
        add(FetchPromotionsList(Constant.products,Constant.hotDeals,event.categoryId,event.selectedCategoryIndex, sortBy: sortBy));
      }else if(event.selectedModuleIndex == 2){
        add(FetchPromotionsList(Constant.products,Constant.shopNow,event.categoryId,event.selectedCategoryIndex, sortBy: sortBy));
      }else if(event.selectedModuleIndex == 3){
        add(FetchPromotionsList(Constant.products,Constant.newArrivals,event.categoryId,event.selectedCategoryIndex, sortBy: sortBy));
      }
    }
  }

  Future<void> _onClearProduct(ClearSearchProductEvent event, Emitter<DealState> emit) async {
    _pageNumber = 1;
    emit( DealStoreLoadedState(storesList: [],selectedCategoryIndex: 0, selectedModuleIndex: 0, isStoreSelected: false, selectedSortBy: state.selectedSortBy));
  }

  Future<void> _onClearDeal(ClearSearchDealsEvent event, Emitter<DealState> emit) async {
    _pageNumber = 1;
    emit( PromotionsLoadedState( promotionsList: [],isStoreSelected: false, selectedCategoryIndex: 0, selectedModuleIndex: 0, selectedSortBy: state.selectedSortBy));
  }

  FutureOr<void> _selectSortBy(SelectSortByEvent event, Emitter<DealState> emit) async {
    if (state is PromotionsLoadedState) {
      final currentState = state as PromotionsLoadedState;
      _pageNumber = 1;
      // Determine the current deal type based on selectedModuleIndex
      String dealType;
      if(currentState.selectedModuleIndex == 0){
        dealType = Constant.allDeals;
      }else if(currentState.selectedModuleIndex == 1){
        dealType = Constant.hotDeals;
      }else if(currentState.selectedModuleIndex == 2){
        dealType = Constant.shopNow;
      }else{
        dealType = Constant.newArrivals;
      }
      // Fetch promotions with new sortBy
      add(FetchPromotionsList(Constant.products, dealType, event.categoryId, currentState.selectedCategoryIndex, sortBy: event.sortBy));
    } else if (state is DealLoadingState) {
      // If loading, just update the state
      emit(DealLoadingState(
        isStoreSelected: state.isStoreSelected,
        selectedCategoryIndex: state.selectedCategoryIndex,
        selectedModuleIndex: state.selectedModuleIndex,
        selectedSortBy: event.sortBy,
      ));
    }
  }

}
