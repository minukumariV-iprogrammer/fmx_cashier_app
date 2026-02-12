part of 'classified_ads_bloc.dart';

abstract class ClassifiedAdsEvent extends Equatable {
  const ClassifiedAdsEvent();

  @override
  List<Object> get props => [];
}

class FetchClassifiedAds extends ClassifiedAdsEvent {
  final String fromWho;
  final String? searchValue;
  const FetchClassifiedAds(this.fromWho, {this.searchValue});

  @override
  List<Object> get props => [fromWho];
}

class FetchMoreClassifiedAds extends ClassifiedAdsEvent {
  final String fromWho;
  final String? searchValue;
  const FetchMoreClassifiedAds(this.fromWho, {this.searchValue});
  @override
  List<Object> get props => [fromWho];
}

class FetchJobAdDetails extends ClassifiedAdsEvent {
  final String adId;
  const FetchJobAdDetails(this.adId);
  @override
  List<Object> get props => [adId];
}