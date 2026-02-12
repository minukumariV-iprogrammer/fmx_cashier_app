part of 'market_place_ads_bloc.dart';

abstract class MarketPlaceAdsState extends Equatable {
  const MarketPlaceAdsState();

  @override
  List<Object> get props => [];
}

class MarketPlaceAdsInitial extends MarketPlaceAdsState {}

class MarketPlaceAdsLoading extends MarketPlaceAdsState {}

class MarketPlaceAdsLoaded extends MarketPlaceAdsState {
  final List<MarkerPlaceAd> ads;
  final bool hasReachedMax;
  final bool isLoadingMore;

  const MarketPlaceAdsLoaded({
    required this.ads,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
  });

  MarketPlaceAdsLoaded copyWith({
    List<MarkerPlaceAd>? ads,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) => MarketPlaceAdsLoaded(
      ads: ads ?? this.ads,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );

  @override
  List<Object> get props => [ads, hasReachedMax, isLoadingMore];
}

class MarketPlaceAdsError extends MarketPlaceAdsState {
  final String message;
  const MarketPlaceAdsError(this.message);
  @override
  List<Object> get props => [message];
}


class MarketPlaceAdsDetailsLoaded extends MarketPlaceAdsState {
  final MarkerPlaceAd productAd;
  const MarketPlaceAdsDetailsLoaded(this.productAd);
  @override
  List<Object> get props => [productAd];
}

class MarketPlaceAdsDetailsError extends MarketPlaceAdsState {
  final String message;

  const MarketPlaceAdsDetailsError(this.message);

  @override
  List<Object> get props => [message];
}