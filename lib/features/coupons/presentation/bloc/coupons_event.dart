part of 'coupons_bloc.dart';

@immutable
sealed class CouponsEvent {}

class FetchCouponsItemList extends CouponsEvent{
  final String filterName;
  FetchCouponsItemList(this.filterName);
}

class FetchMoreCouponsItemList extends CouponsEvent{
  final String filterName;
  FetchMoreCouponsItemList(this.filterName);
}
