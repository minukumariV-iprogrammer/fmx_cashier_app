import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/market_place_entity.dart';
import '../../../domain/usecases/get_martket_place.dart';

part 'market_place_state.dart';

class MarketPlaceCubit extends Cubit<MarketPlaceState> {
  final GetMarketPlace getMarketPlaceUseCase;
  MarketPlaceCubit({required this.getMarketPlaceUseCase}) : super(MarketPlaceInitial());

  Future<void> getMarketPlaceList() async {
    emit(MarketPlaceLoadingState());
    try {
      final result = await getMarketPlaceUseCase();
      result.fold((failure) {
        emit(MarketPlaceErrorState());
      }, (success) {
        emit(MarketPlaceSuccessState(success));
      },);
    } catch (e) {
      emit(MarketPlaceErrorState());
    }
  }
}
