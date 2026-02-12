part of 'tab_coupons_cubit.dart';

@immutable
sealed class TabCouponsState {}

final class TabCouponsInitial extends TabCouponsState {
  final int tabIndex;
  TabCouponsInitial(this.tabIndex);
}
