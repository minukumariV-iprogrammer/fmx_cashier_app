abstract class DealEvent {}

class LoadCarouselBannerEvent extends DealEvent {}

class SwitchMainTabEvent extends DealEvent {
  final int? selectedIndex;
  final int? selectedModuleIndex;
  SwitchMainTabEvent({this.selectedIndex,this.selectedModuleIndex});
}

class SwitchModuleTabEvent extends DealEvent {
  final int selectedModuleIndex;
  SwitchModuleTabEvent(this.selectedModuleIndex);
}

class UpdateSelectedFiltersEvent extends DealEvent {
  final List<int> selectedIndices;
  UpdateSelectedFiltersEvent(this.selectedIndices);
}

class LoadProductsEvent extends DealEvent {
  LoadProductsEvent();
}

class LoadStoresEvent extends DealEvent {
  LoadStoresEvent();
}

class UpdateCurrentPageNoEvent extends DealEvent {}

class LoadProductDetailEvent extends DealEvent {
  final int productId;
  LoadProductDetailEvent(this.productId);
}


class FetchStoreWithPromotionsList extends DealEvent{
  final String moduleName;
  final String categoryId;
  final int categoryIdIndex;
  final String? searchValue;
  FetchStoreWithPromotionsList(this.moduleName, this.categoryId,this.categoryIdIndex,{this.searchValue});
}

class FetchMoreStoreWithPromotionsList extends DealEvent{
  final String moduleName;
  final String categoryId;
  final int categoryIdIndex;
  final String? searchValue;
  FetchMoreStoreWithPromotionsList(this.moduleName, this.categoryId,this.categoryIdIndex,{this.searchValue});
}

class FetchPromotionsList extends DealEvent{
  final String moduleName;
  final String dealType;
  final String categoryId;
  final int categoryIdIndex;
  final String? searchValue;
  final bool? isFavorite;
  final String? sortBy;
  FetchPromotionsList(this.moduleName, this.dealType, this.categoryId,this.categoryIdIndex,{this.searchValue,this.isFavorite, this.sortBy});
}

class FetchMorePromotionsList extends DealEvent{
  final String moduleName;
  final String dealType;
  final String categoryId;
  final int categoryIdIndex;
  final String? searchValue;
  final bool? isFavorite;
  final String? sortBy;
  FetchMorePromotionsList(this.moduleName, this.dealType, this.categoryId,this.categoryIdIndex,{this.searchValue,this.isFavorite, this.sortBy});
}

class FetchStoreDetails extends DealEvent {
  final String storeId;
  FetchStoreDetails(this.storeId);
}
class FetchPromotionDetails extends DealEvent {
  final String storeId;
  final String promotionId;
  FetchPromotionDetails(this.storeId, this.promotionId);
}
class SelectCategoryFilterEvent extends DealEvent {
  final int selectedCategoryIndex;
  final int selectedModuleIndex;
  final String categoryId;
  final String type;
  SelectCategoryFilterEvent(this.selectedCategoryIndex,this.selectedModuleIndex,this.categoryId,this.type);
}
class ClearSearchDealsEvent extends DealEvent {
  ClearSearchDealsEvent();
}
class ClearSearchProductEvent extends DealEvent {
  ClearSearchProductEvent();
}

class SelectSortByEvent extends DealEvent {
  final String sortBy;
  final String categoryId;
  SelectSortByEvent(this.sortBy, this.categoryId);
}