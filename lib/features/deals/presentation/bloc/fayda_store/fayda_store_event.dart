part of 'fayda_store_bloc.dart';

abstract class FaydaStoreEvent {}

class LoadCarouselBannerEvent extends FaydaStoreEvent {}

class FetchFaydaStoreList extends FaydaStoreEvent{
  final String categoryId;
  final int categoryIdIndex;
  final String? searchValue;
  FetchFaydaStoreList(this.categoryId,this.categoryIdIndex, {this.searchValue});
}

class FetchMoreFaydaStoreList extends FaydaStoreEvent{
  final String categoryId;
  final int categoryIdIndex;
  final String? searchValue;
  FetchMoreFaydaStoreList(this.categoryId,this.categoryIdIndex, {this.searchValue});
}

class FetchStoreDetails extends FaydaStoreEvent {
  final String storeId;
  FetchStoreDetails(this.storeId);
}

class SelectCategoryFilterEvent extends FaydaStoreEvent {
  final int selectedCategoryIndex;
  final String categoryId;
  SelectCategoryFilterEvent(this.selectedCategoryIndex,this.categoryId);
}

class ClearSearchStoreEvent extends FaydaStoreEvent {
  final int selectedCategoryIndex;
  ClearSearchStoreEvent(this.selectedCategoryIndex);
}


class ClearFaydaSearchStoreEvent extends FaydaStoreEvent {
}