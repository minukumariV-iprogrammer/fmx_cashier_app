import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'tab_coupons_state.dart';

class TabCouponsCubit extends Cubit<TabCouponsState> {
  TabCouponsCubit() : super(TabCouponsInitial(0));
  void changeTab(int index) {
    emit(TabCouponsInitial(index));
  }
}