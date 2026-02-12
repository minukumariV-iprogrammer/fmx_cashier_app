part of 'market_place_ads_bloc.dart';

abstract class MarketPlaceAdsEvent extends Equatable {
  const MarketPlaceAdsEvent();

  @override
  List<Object> get props => [];
}

class FetchMarketPlaceAds extends MarketPlaceAdsEvent {
  final String fromWho;
  final String categoryId;
  final String? searchValue;
  const FetchMarketPlaceAds(this.fromWho, this.categoryId, {this.searchValue});

  @override
  List<Object> get props => [fromWho];
}

class FetchMoreMarketPlaceAds extends MarketPlaceAdsEvent {
  final String fromWho;
  final String categoryId;
  final String? searchValue;
  const FetchMoreMarketPlaceAds(this.fromWho, this.categoryId, {this.searchValue});
  @override
  List<Object> get props => [fromWho];
}

class FetchMarketPlaceDetails extends MarketPlaceAdsEvent {
  final String productId;
  const FetchMarketPlaceDetails(this.productId);
  @override
  List<Object> get props => [productId];
}