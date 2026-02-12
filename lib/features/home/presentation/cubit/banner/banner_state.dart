part of 'banner_cubit.dart';

sealed class BannerState extends Equatable {
  const BannerState();

  @override
  List<Object?> get props => [];
}

final class BannerInitial extends BannerState {}

final class BannerLoadingState extends BannerState {}

final class BannerSuccessState extends BannerState {
  final List<BannerEntity> bannerList;
  final int currentIndex;

  const BannerSuccessState({
    this.bannerList = const [],
    this.currentIndex = 0,
  });

  @override
  List<Object?> get props => [bannerList, currentIndex];

  BannerSuccessState copyWith({
    List<BannerEntity>? bannerList,
    int? currentIndex,
  }) => BannerSuccessState(
      bannerList: bannerList ?? this.bannerList,
      currentIndex: currentIndex ?? this.currentIndex,
    );
}

final class BannerErrorState extends BannerState {
  final String errorMessage;

  const BannerErrorState({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}