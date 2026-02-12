import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/market_ad.dart';
import '../../../domain/usecase/details_market_place_ad.dart';
import '../../../domain/usecase/list_market_place_ad.dart';

part 'market_place_ads_event.dart';
part 'market_place_ads_state.dart';

class MarketPlaceAdsBloc extends Bloc<MarketPlaceAdsEvent, MarketPlaceAdsState> {
  final ListMarketPlaceAd listMarketPlaceAd;
  final DetailsMarketPlaceAd detailsMarketPlaceAd;
  int _pageNumber = 1;
  static const int _pageSize = 10;

  MarketPlaceAdsBloc({required this.listMarketPlaceAd, required this.detailsMarketPlaceAd}) : super(MarketPlaceAdsInitial()) {
    on<FetchMarketPlaceAds>(_onFetchMarketPlaceAds);
    on<FetchMoreMarketPlaceAds>(_onFetchMoreMarketPlaceAds);
    on<FetchMarketPlaceDetails>(_onFetchProductDetails);
  }

  Future<void> _onFetchMarketPlaceAds(
      FetchMarketPlaceAds event, Emitter<MarketPlaceAdsState> emit) async {
    emit(MarketPlaceAdsLoading());
    try {
      final result = await listMarketPlaceAd(event.fromWho, _pageNumber,event.categoryId,event.searchValue);
      result.fold(
            (failure) => emit(MarketPlaceAdsError(failure.message)),
            (ads) => emit(MarketPlaceAdsLoaded(ads: ads, hasReachedMax: ads.length < _pageSize)),
      );
    } catch (e) {
      emit(MarketPlaceAdsError(e.toString()));
    }
  }

  Future<void> _onFetchMoreMarketPlaceAds(
      FetchMoreMarketPlaceAds event, Emitter<MarketPlaceAdsState> emit) async {
    if (state is MarketPlaceAdsLoaded) {
      final currentState = state as MarketPlaceAdsLoaded;
      if (currentState.hasReachedMax || currentState.isLoadingMore) return;

      emit(currentState.copyWith(isLoadingMore: true));
      _pageNumber++;

      try {
        final result = await listMarketPlaceAd(event.fromWho, _pageNumber,event.categoryId,event.searchValue);
        result.fold(
              (failure) {
            _pageNumber--; // Revert page number on failure
            emit(MarketPlaceAdsError(failure.message));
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
        emit(MarketPlaceAdsError(e.toString()));
      }
    }
  }

  Future<void> _onFetchProductDetails(
      FetchMarketPlaceDetails event, Emitter<MarketPlaceAdsState> emit) async {
    emit(MarketPlaceAdsLoading());
    try {
      final result = await detailsMarketPlaceAd(event.productId);
      result.fold(
            (failure) => emit(MarketPlaceAdsDetailsError(failure.message)),
            (jobAd) => emit(MarketPlaceAdsDetailsLoaded(jobAd)),
      );
    } catch (e) {
      emit(MarketPlaceAdsDetailsError(e.toString()));
    }
  }
}