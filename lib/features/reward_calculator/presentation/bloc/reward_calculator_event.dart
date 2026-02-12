part of 'reward_calculator_bloc.dart';

abstract class RewardCalculatorEvent extends Equatable {
  const RewardCalculatorEvent();
  @override
  List<Object?> get props => [];
}

class FetchStores extends RewardCalculatorEvent {
  final String? searchQuery;
  final String? from;
  const FetchStores({this.searchQuery,this.from});
}

class FetchMoreStores extends RewardCalculatorEvent {
  final String? searchQuery;
  final String? from;
  const FetchMoreStores({this.searchQuery,this.from});
}

class StoreSelected extends RewardCalculatorEvent {
  final Store store;
  const StoreSelected(this.store);
  @override
  List<Object?> get props => [store];
}

class CategorySelected extends RewardCalculatorEvent {
  final Category category;
  const CategorySelected(this.category);
  @override
  List<Object?> get props => [category];
}

class SubCategorySelected extends RewardCalculatorEvent {
  final SubCategory subCategory;
  const SubCategorySelected(this.subCategory);
  @override
  List<Object?> get props => [subCategory];
}

class CalculateReward extends RewardCalculatorEvent {
  final num storeSubcategoryMappingId;
  final num mrp;
  final String storeId;
  const CalculateReward({required this.storeSubcategoryMappingId,required this.mrp,required this.storeId});
  @override
  List<Object?> get props => [storeSubcategoryMappingId,mrp,storeId];
}