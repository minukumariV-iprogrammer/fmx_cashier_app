part of 'classified_ads_bloc.dart';

abstract class ClassifiedAdsState extends Equatable {
  const ClassifiedAdsState();

  @override
  List<Object> get props => [];
}

class ClassifiedAdsInitial extends ClassifiedAdsState {}

class ClassifiedAdsLoading extends ClassifiedAdsState {}

class ClassifiedAdsLoaded extends ClassifiedAdsState {
  final List<JobAd> ads;
  final bool hasReachedMax;
  final bool isLoadingMore;

  const ClassifiedAdsLoaded({
    required this.ads,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
  });

  ClassifiedAdsLoaded copyWith({
    List<JobAd>? ads,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) => ClassifiedAdsLoaded(
      ads: ads ?? this.ads,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );

  @override
  List<Object> get props => [ads, hasReachedMax, isLoadingMore];
}

class ClassifiedAdsError extends ClassifiedAdsState {
  final String message;
  const ClassifiedAdsError(this.message);
  @override
  List<Object> get props => [message];
}


class ClassifiedAdsDetailsLoaded extends ClassifiedAdsState {
  final JobAd jobAd;
  const ClassifiedAdsDetailsLoaded(this.jobAd);
  @override
  List<Object> get props => [jobAd];
}

class ClassifiedAdsDetailsError extends ClassifiedAdsState {
  final String message;

  const ClassifiedAdsDetailsError(this.message);

  @override
  List<Object> get props => [message];
}