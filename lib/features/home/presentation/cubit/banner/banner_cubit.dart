import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/banner_entity.dart';
import '../../../domain/usecases/get_banner.dart';

part 'banner_state.dart';

class BannerCubit extends Cubit<BannerState> {
  final GetBannerDetails _getBannerUseCase;

  BannerCubit(this._getBannerUseCase) : super(BannerInitial());

  Future<void> getBanner(String forPage) async {
    emit(BannerLoadingState());
    final result = await _getBannerUseCase(forPage);
    result.fold(
          (failure) => emit(const BannerErrorState(errorMessage: "Failed to load banners.")),
          (banners) => emit(BannerSuccessState(bannerList: banners)),
    );
  }

  /// This method is called by the [CarouselSlider]'s `onPageChanged` callback.
  /// It updates the state with the new index to rebuild the indicator dots.
  void onPageChanged(int index) {
    if (state is BannerSuccessState) {
      final currentState = state as BannerSuccessState;
      // The index from CarouselSlider is the correct, real index.
      // We just need to emit a new state with it.
      emit(currentState.copyWith(currentIndex: index));
    }
  }

}

extension BannerSuccessStateCopyWith on BannerSuccessState {
  BannerSuccessState copyWith({
    List<BannerEntity>? bannerList,
    List<BannerEntity>? loopedList,
    int? currentIndex,
  }) => BannerSuccessState(
      bannerList: bannerList ?? this.bannerList,
      currentIndex: currentIndex ?? this.currentIndex,
    );
}
