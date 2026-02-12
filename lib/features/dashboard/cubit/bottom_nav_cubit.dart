import 'package:flutter_bloc/flutter_bloc.dart';

// ignore: depend_on_referenced_packages

part 'bottom_nav_state.dart';

class BottomNavCubit extends Cubit<BottomNavState> {
  BottomNavCubit() : super(const BottomNavInitial());

  void changePage(int index) {
    emit(BottomNavIndexChanged(index));
  }

  void centerButtonTapped() {
    emit(const BottomNavIndexChanged(99));
  }

  void navigateToDeal(int index, int subIndex){
    emit(BottomNavDealPageNav(index,subIndex));
  }

  void navigateToFaydaStore(int index,String categoryId,int categoryIdIndex) {
    emit(BottomNavFaydaPageNav(index,categoryId,categoryIdIndex));
  }

}