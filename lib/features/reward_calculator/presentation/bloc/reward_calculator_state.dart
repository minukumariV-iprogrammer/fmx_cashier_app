part of 'reward_calculator_bloc.dart';

enum StoreStatus { initial, loading, success, failure, loadingMore }

class RewardCalculatorState extends Equatable {
  final List<Store> stores;
  final Store? selectedStore;
  final Category? selectedCategory;
  final SubCategory? selectedSubCategory;
  final List<Category> availableCategories;
  final List<SubCategory> availableSubCategories;
  final bool hasReachedMax;
  final int currentPage;
  final String currentSearchQuery;
  final String? currentFrom;
  final StoreStatus status;
  final RewardEntity? reward;

  const RewardCalculatorState({
    this.stores = const [],
    this.selectedStore,
    this.selectedCategory,
    this.selectedSubCategory,
    this.availableCategories = const [],
    this.availableSubCategories = const [],
    this.hasReachedMax = false,
    this.currentPage = 0,
    this.currentSearchQuery = '',
    this.currentFrom,
    this.status = StoreStatus.initial,
    this.reward,
  });

  RewardCalculatorState copyWith({
    List<Store>? stores,
    Store? selectedStore,
    Category? selectedCategory,
    SubCategory? selectedSubCategory,
    List<Category>? availableCategories,
    List<SubCategory>? availableSubCategories,
    bool? hasReachedMax,
    int? currentPage,
    String? currentSearchQuery,
    String? currentFrom,
    StoreStatus? status,
    RewardEntity? reward,
    bool clearStore = false,
    bool clearCategory = false,
    bool clearSubCategory = false,
  }) => RewardCalculatorState(
      stores: stores ?? this.stores,
      selectedStore: clearStore ? null : selectedStore ?? this.selectedStore,
      selectedCategory: clearCategory ? null : selectedCategory ?? this.selectedCategory,
      selectedSubCategory: clearSubCategory ? null : selectedSubCategory ?? this.selectedSubCategory,
      availableCategories: availableCategories ?? this.availableCategories,
      availableSubCategories: availableSubCategories ?? this.availableSubCategories,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentPage: currentPage ?? this.currentPage,
      currentSearchQuery: currentSearchQuery ?? this.currentSearchQuery,
      currentFrom: currentFrom ?? this.currentFrom,
      status: status ?? this.status,
      reward: reward ?? this.reward,
    );

  @override
  List<Object?> get props => [
    stores,
    selectedStore,
    selectedCategory,
    selectedSubCategory,
    availableCategories,
    availableSubCategories,
    hasReachedMax,
    currentPage,
    currentSearchQuery,
    currentFrom,
    status,
    reward,
  ];
}
