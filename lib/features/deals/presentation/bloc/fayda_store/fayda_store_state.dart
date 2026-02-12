part of 'fayda_store_bloc.dart';

abstract class FaydaStoreState extends Equatable {
  final int selectedCategoryIndex;
  const FaydaStoreState({required this.selectedCategoryIndex});

  @override
  List<Object?> get props => [selectedCategoryIndex];
}

class FaydaStoreInitial extends FaydaStoreState {
  const FaydaStoreInitial() : super(selectedCategoryIndex: 0);
}

class FaydaStoreLoadingState extends FaydaStoreState {
  const FaydaStoreLoadingState({required super.selectedCategoryIndex});
}

class FaydaStoreLoadedState extends FaydaStoreState {
  final List<FaydaStoreEntity> faydaStores;
  final bool hasReachedMax;
  final bool isLoadingMore;
  const FaydaStoreLoadedState({
    required this.faydaStores,
    required super.selectedCategoryIndex, this.hasReachedMax = false,
    this.isLoadingMore = false,
  });

  FaydaStoreLoadedState copyWith({
    List<FaydaStoreEntity>? faydaStores,
    bool? hasReachedMax,
    bool? isLoadingMore,
  })=> FaydaStoreLoadedState(
      faydaStores: faydaStores ?? this.faydaStores,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      selectedCategoryIndex: selectedCategoryIndex,
    );
  @override
  List<Object?> get props => [
    faydaStores,
    hasReachedMax,
    isLoadingMore,
    selectedCategoryIndex,
  ];
}

class StoreDetailsLoadedState extends FaydaStoreState {
  final StoreDetailsEntity storeDetails;
  const StoreDetailsLoadedState({
    required this.storeDetails,
    required super.selectedCategoryIndex,
  });

  StoreDetailsLoadedState copyWith({
    StoreDetailsEntity? storeDetails
  })=> StoreDetailsLoadedState(
      storeDetails: storeDetails ?? this.storeDetails,
      selectedCategoryIndex: selectedCategoryIndex,
    );
  @override
  List<Object?> get props => [
    storeDetails,
    selectedCategoryIndex
  ];
}

class FaydaStoreError extends FaydaStoreState {
  final String message;
  const FaydaStoreError(this.message,{
    required super.selectedCategoryIndex
  });
  @override
  List<Object> get props => [message,selectedCategoryIndex];
}