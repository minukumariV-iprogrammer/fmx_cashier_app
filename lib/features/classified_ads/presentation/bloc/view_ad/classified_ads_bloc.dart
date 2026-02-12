import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/job_ad.dart';
import '../../../domain/usecase/details_classified_ad.dart';
import '../../../domain/usecase/list_classified_ad.dart';

part 'classified_ads_event.dart';
part 'classified_ads_state.dart';

class ClassifiedAdsBloc extends Bloc<ClassifiedAdsEvent, ClassifiedAdsState> {
  final ListCreateClassifiedAd listCreateClassifiedAd;
  final DetailsCreateClassifiedAd detailsCreateClassifiedAd;
  int _pageNumber = 1;
  static const int _pageSize = 10;

  ClassifiedAdsBloc({required this.listCreateClassifiedAd, required this.detailsCreateClassifiedAd}) : super(ClassifiedAdsInitial()) {
    on<FetchClassifiedAds>(_onFetchClassifiedAds);
    on<FetchMoreClassifiedAds>(_onFetchMoreClassifiedAds);
    on<FetchJobAdDetails>(_onFetchJobAdDetails);
  }

  Future<void> _onFetchClassifiedAds(
      FetchClassifiedAds event, Emitter<ClassifiedAdsState> emit) async {
    emit(ClassifiedAdsLoading());
    try {
      final result = await listCreateClassifiedAd(event.fromWho, _pageNumber,event.searchValue);
      result.fold(
            (failure) => emit(ClassifiedAdsError(failure.message)),
            (ads) => emit(ClassifiedAdsLoaded(ads: ads, hasReachedMax: ads.length < _pageSize)),
      );
    } catch (e) {
      emit(ClassifiedAdsError(e.toString()));
    }
  }

  Future<void> _onFetchMoreClassifiedAds(
      FetchMoreClassifiedAds event, Emitter<ClassifiedAdsState> emit) async {
    if (state is ClassifiedAdsLoaded) {
      final currentState = state as ClassifiedAdsLoaded;
      if (currentState.hasReachedMax || currentState.isLoadingMore) return;

      emit(currentState.copyWith(isLoadingMore: true));
      _pageNumber++;

      try {
        final result = await listCreateClassifiedAd(event.fromWho, _pageNumber,event.searchValue);
        result.fold(
              (failure) {
            _pageNumber--; // Revert page number on failure
            emit(ClassifiedAdsError(failure.message));
          },
              (newAds) {
            emit(currentState.copyWith(
              ads: List.of(currentState.ads)..addAll(newAds),
              hasReachedMax: newAds.length < _pageSize,
              isLoadingMore: false,
            ));
          },
        );
      } catch (e) {
        _pageNumber--; // Revert page number on error
        emit(ClassifiedAdsError(e.toString()));
      }
    }
  }

  Future<void> _onFetchJobAdDetails(
      FetchJobAdDetails event, Emitter<ClassifiedAdsState> emit) async {
    emit(ClassifiedAdsLoading());
    try {
      final result = await detailsCreateClassifiedAd(event.adId);
      result.fold(
            (failure) => emit(ClassifiedAdsDetailsError(failure.message)),
            (jobAd) => emit(ClassifiedAdsDetailsLoaded(jobAd)),
      );
    } catch (e) {
      emit(ClassifiedAdsDetailsError(e.toString()));
    }
  }
}