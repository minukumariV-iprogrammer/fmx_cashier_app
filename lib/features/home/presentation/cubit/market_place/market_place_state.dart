part of 'market_place_cubit.dart';

@immutable
sealed class MarketPlaceState {}

final class MarketPlaceInitial extends MarketPlaceState {}

class MarketPlaceLoadingState extends MarketPlaceState {}

class MarketPlaceSuccessState extends MarketPlaceState {
  final List<MarketplaceItemEntity> upComingMarketPlace;

  MarketPlaceSuccessState(this.upComingMarketPlace);
}

class MarketPlaceErrorState extends MarketPlaceState {}
