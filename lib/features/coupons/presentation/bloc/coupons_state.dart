part of 'coupons_bloc.dart';

@immutable
sealed class CouponsState {}

final class CouponsInitial extends CouponsState {}

final class CouponsLoadingState extends CouponsState {}

final class CouponsLoadedState extends CouponsState {
  final List<CouponEntity> coupons;
  final CouponHistorySummaryEntity summary;
  final bool hasReachedMax;
  final bool isLoadingMore;
  CouponsLoadedState({
    required this.coupons,
    required this.summary,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
  });
  CouponsLoadedState copyWith({
    List<CouponEntity>? coupons,
    CouponHistorySummaryEntity? summary,
    bool? hasReachedMax,
    bool? isLoadingMore})
  => CouponsLoadedState(
      coupons: coupons ?? this.coupons,
      summary: summary ?? this.summary,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );

  List<Object?> get props => [
    coupons,
    summary,
    hasReachedMax,
    isLoadingMore,
  ];

}
final class CouponsError extends CouponsState {}