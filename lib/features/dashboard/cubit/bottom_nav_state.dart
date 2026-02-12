part of 'bottom_nav_cubit.dart';

abstract class BottomNavState {
  final int selectedIndex;
  const BottomNavState(this.selectedIndex);
}

class BottomNavInitial extends BottomNavState {
  const BottomNavInitial() : super(0); // Default to first item
}

class BottomNavIndexChanged extends BottomNavState {
  const BottomNavIndexChanged(super.selectedIndex);
}

class BottomNavDealPageNav extends BottomNavState{
  final int subTabIndex;
  BottomNavDealPageNav(super.selectedIndex,this.subTabIndex);
}

class BottomNavFaydaPageNav extends BottomNavState{
  final String categoryId;
  final int categoryIdIndex;
  BottomNavFaydaPageNav(super.selectedIndex,this.categoryId,this.categoryIdIndex);
}