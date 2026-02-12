import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/category.dart';
import '../../domain/entities/reward_entity.dart';
import '../../domain/entities/store.dart';
import '../../domain/entities/sub_category.dart';
import '../../domain/usecase/get_rewards_usecase.dart';
import '../../domain/usecase/get_store_usecase.dart';

part 'reward_calculator_event.dart';
part 'reward_calculator_state.dart';

class RewardCalculatorBloc extends Bloc<RewardCalculatorEvent, RewardCalculatorState> {
  final GetStoresUsercase _getStores;
  final GetRewardsUsecase _getRewards;

  RewardCalculatorBloc(this._getStores,this._getRewards) : super(const RewardCalculatorState()) {
    on<FetchStores>(_onFetchStores);
    on<FetchMoreStores>(_onFetchMoreStores);
    on<StoreSelected>(_onStoreSelected);
    on<CategorySelected>(_onCategorySelected);
    on<SubCategorySelected>(_onSubCategorySelected);
    on<CalculateReward>(_onCalculateReward);
  }

  Future<void> _onFetchStores(FetchStores event, Emitter<RewardCalculatorState> emit) async {
    final searchQuery = event.searchQuery == "" ? null : event.searchQuery;
    final from = event.from ?? state.currentFrom;
    emit(state.copyWith(
        status: StoreStatus.loading,
        currentSearchQuery: searchQuery,
        currentFrom: from,
        currentPage: 1,
        stores: [],
        hasReachedMax: false));
    try {
      final stores = await _getStores(1, searchQuery, from);
      stores.fold((failure){
        emit(state.copyWith(status: StoreStatus.failure));
      }, (stores){
        emit(state.copyWith(
          status: StoreStatus.success,
          stores: stores,
          currentPage: state.currentPage,
          hasReachedMax: stores.isEmpty,
        ));
      });
    } catch (_) {
      emit(state.copyWith(status: StoreStatus.failure));
    }
  }

  Future<void> _onFetchMoreStores(FetchMoreStores event, Emitter<RewardCalculatorState> emit) async {
    if (state.hasReachedMax || state.status == StoreStatus.loadingMore) return;

    emit(state.copyWith(status: StoreStatus.loadingMore));
    try {
      final nextPage = state.currentPage + 1;
      final from = event.from ?? state.currentFrom;
      final stores = await _getStores(nextPage, state.currentSearchQuery, from);
      stores.fold((failure){
        emit(state.copyWith(status: StoreStatus.failure));
      }, (newStores){
        emit(state.copyWith(
          status: StoreStatus.success,
          stores: List.of(state.stores)..addAll(newStores),
          hasReachedMax: newStores.length < 10,
          currentPage: nextPage,
        ));
      });
    } catch (_) {
      emit(state.copyWith(status: StoreStatus.failure));
    }
  }

  void _onStoreSelected(StoreSelected event, Emitter<RewardCalculatorState> emit) {
    emit(state.copyWith(
      selectedStore: event.store,
      availableCategories: event.store.categories,
      clearCategory: true,
      availableSubCategories: [],
      clearSubCategory: true,
    ));
  }

  void _onCategorySelected(CategorySelected event, Emitter<RewardCalculatorState> emit) {
    emit(state.copyWith(
      selectedCategory: event.category,
      availableSubCategories: event.category.subCategories,
      clearSubCategory: true,
    ));
  }

  void _onSubCategorySelected(SubCategorySelected event, Emitter<RewardCalculatorState> emit) {
    emit(state.copyWith(selectedSubCategory: event.subCategory));
  }

  Future<void> _onCalculateReward(CalculateReward event, Emitter<RewardCalculatorState> emit) async {
    emit(state.copyWith(status: StoreStatus.loading));
    try{
      final rewards = await _getRewards(event.storeSubcategoryMappingId,event.mrp,event.storeId);
      rewards.fold((failure){
        emit(state.copyWith(status: StoreStatus.failure));
      }, (rewards){
        emit(state.copyWith(status: StoreStatus.success,reward: rewards));
      });
    }catch(_){
      emit(state.copyWith(status: StoreStatus.failure));
    }
  }
}