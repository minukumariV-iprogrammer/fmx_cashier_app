import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/coupon_entity.dart';
import '../../domain/entities/coupon_history_summary_entity.dart';
import '../../domain/usecase/get_coupons.dart';

part 'coupons_event.dart';
part 'coupons_state.dart';

class CouponsBloc extends Bloc<CouponsEvent, CouponsState> {
  final GetCoupons getCouponsUseCase;
  int _pageNumber = 1;
  static const int _pageSize = 10;
  CouponsBloc({
    required this.getCouponsUseCase,
  }) : super(CouponsInitial()) {
    on<FetchCouponsItemList>(_fetchCoupons);
    on<FetchMoreCouponsItemList>(_fetchMoreCoupons);
  }
  Future<void> _fetchCoupons(FetchCouponsItemList event, Emitter<CouponsState> emit) async {
    emit(CouponsLoadingState());
    try {
      _pageNumber = 1;
      final result = await getCouponsUseCase(event.filterName, _pageNumber);
      result.fold(
              (failure) => emit(CouponsError()),
              (sharedEntity) =>
              emit(CouponsLoadedState(
                coupons: sharedEntity.coupons,
                summary: sharedEntity.summary,
                hasReachedMax: sharedEntity.coupons.length < _pageSize,
              ))
      );
    } catch (e) {
      emit(CouponsError());
    }
  }

  Future<void> _fetchMoreCoupons(FetchMoreCouponsItemList event,
      Emitter<CouponsState> emit) async {
    if (state is CouponsLoadedState) {
      final currentState = state as CouponsLoadedState;
      if (currentState.hasReachedMax || currentState.isLoadingMore) return;
      emit(currentState.copyWith(isLoadingMore: true));

      _pageNumber++;
      try {
        final result = await getCouponsUseCase(event.filterName, _pageNumber);
        result.fold(
              (failure) {
            _pageNumber--;
            emit(CouponsError());
          },
              (sharedEntity) {
            emit(currentState.copyWith(
              coupons: List.of(currentState.coupons)
                ..addAll(sharedEntity.coupons),
              hasReachedMax: sharedEntity.coupons.length < _pageSize,
              summary: sharedEntity.summary,
              isLoadingMore: false,
            ));
          },
        );
      } catch (e) {
        _pageNumber--;
        emit(CouponsError());
      }
    }
  }

}
