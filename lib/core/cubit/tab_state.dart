part of 'tab_cubit.dart';
abstract class TabState {}

class TabInitial extends TabState {
  final int tabIndex;
  TabInitial(this.tabIndex);
}

