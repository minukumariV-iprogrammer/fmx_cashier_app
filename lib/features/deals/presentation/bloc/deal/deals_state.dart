import 'package:equatable/equatable.dart';

import '../../../domain/entities/promotions_details_entity.dart';
import '../../../domain/entities/promotions_entity.dart';
import '../../../domain/entities/store_details_entity.dart';
import '../../../domain/entities/store_entity.dart';

abstract class DealState extends Equatable {
  final bool isStoreSelected;
  final int selectedCategoryIndex;
  final int selectedModuleIndex;
  final String selectedSortBy;

  const DealState({required this.isStoreSelected, required this.selectedCategoryIndex, required this.selectedModuleIndex, this.selectedSortBy = "recent"});

  @override
  List<Object?> get props => [isStoreSelected, selectedCategoryIndex, selectedModuleIndex, selectedSortBy];
}

class DealInitialState extends DealState {
  const DealInitialState() : super(isStoreSelected: true, selectedCategoryIndex: 0, selectedModuleIndex: 0, selectedSortBy: "recent");
}

class DealLoadingState extends DealState {
  const DealLoadingState({required super.isStoreSelected, required super.selectedCategoryIndex, required super.selectedModuleIndex, super.selectedSortBy = "recent"});
}

class DealStoreError extends DealState {
  final String message;
  const DealStoreError(this.message,{required super.isStoreSelected, required super.selectedCategoryIndex, required super.selectedModuleIndex, super.selectedSortBy = "recent"});
  @override
  List<Object> get props => [message, isStoreSelected, selectedCategoryIndex, selectedModuleIndex, selectedSortBy];
}

class DealStoreLoadedState extends DealState {
  final List<StoreEntity> storesList;
  final bool hasReachedMax;
  final bool isLoadingMore;
  const DealStoreLoadedState({
    required this.storesList,
    required super.isStoreSelected, required super.selectedCategoryIndex, required super.selectedModuleIndex, this.hasReachedMax = false,
    this.isLoadingMore = false, super.selectedSortBy = "recent",
  });

  DealStoreLoadedState copyWith({
    List<StoreEntity>? storesList,
    bool? hasReachedMax,
    bool? isLoadingMore,
    String? selectedSortBy,
  })=> DealStoreLoadedState(
      storesList: storesList ?? this.storesList,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isStoreSelected: isStoreSelected,
      selectedCategoryIndex: selectedCategoryIndex,
      selectedModuleIndex: selectedModuleIndex,
      selectedSortBy: selectedSortBy ?? this.selectedSortBy,
    );
  @override
  List<Object?> get props => [
    storesList,
    hasReachedMax,
    isLoadingMore,
    isStoreSelected,
    selectedCategoryIndex,
    selectedModuleIndex,
  ];
}

class PromotionsLoadedState extends DealState {
  final List<PromotionsEntity> promotionsList;
  final bool hasReachedMax;
  final bool isLoadingMore;

  const PromotionsLoadedState({
    required this.promotionsList,
    required super.isStoreSelected, required super.selectedCategoryIndex, required super.selectedModuleIndex, this.hasReachedMax = false,
    this.isLoadingMore = false, super.selectedSortBy = "recent",
  });

  PromotionsLoadedState copyWith({
    List<PromotionsEntity>? promotionsList,
    bool? hasReachedMax,
    bool? isLoadingMore,
    String? selectedSortBy,
  })=> PromotionsLoadedState(
      promotionsList: promotionsList ?? this.promotionsList,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isStoreSelected: isStoreSelected,
      selectedCategoryIndex: selectedCategoryIndex,
      selectedModuleIndex: selectedModuleIndex,
      selectedSortBy: selectedSortBy ?? this.selectedSortBy,
    );
  @override
  List<Object?> get props => [
    promotionsList,
    hasReachedMax,
    isLoadingMore,
    isStoreSelected,
    selectedCategoryIndex,
  ];
}

class StoreDetailsLoadedState extends DealState {
  final StoreDetailsEntity storeDetails;
  const StoreDetailsLoadedState({
    required this.storeDetails,
    required super.isStoreSelected,
    required super.selectedCategoryIndex,
    required super.selectedModuleIndex,
    super.selectedSortBy = "recent",
  });

  StoreDetailsLoadedState copyWith({
    StoreDetailsEntity? storeDetails
  })=> StoreDetailsLoadedState(
      storeDetails: storeDetails ?? this.storeDetails,
      isStoreSelected: isStoreSelected,
      selectedCategoryIndex: selectedCategoryIndex,
      selectedModuleIndex: selectedModuleIndex,
    );
  @override
  List<Object?> get props => [
    storeDetails,
    isStoreSelected,
    selectedCategoryIndex
    ,selectedModuleIndex
  ];
}

class PromotionsDetailsLoadedState extends DealState {
  final PromotionsDetailsEntity promotionsEntity;
  const PromotionsDetailsLoadedState({
    required this.promotionsEntity,
    required super.isStoreSelected,
    required super.selectedCategoryIndex,
    required super.selectedModuleIndex,
    super.selectedSortBy = "recent",
  });

  PromotionsDetailsLoadedState copyWith({
    PromotionsDetailsEntity? promotionsEntity
  })=> PromotionsDetailsLoadedState(
      promotionsEntity: promotionsEntity ?? this.promotionsEntity,
      isStoreSelected: isStoreSelected,
      selectedCategoryIndex: selectedCategoryIndex,
      selectedModuleIndex: selectedModuleIndex,
    );
  @override
  List<Object?> get props => [
    promotionsEntity,
    isStoreSelected,
    selectedCategoryIndex
    ,selectedModuleIndex
  ];
}