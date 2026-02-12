part of 'tab_event_cubit.dart';

@immutable
sealed class TabEventState {}

final class TabEventInitial extends TabEventState {
  final int tabIndex;
  TabEventInitial(this.tabIndex);

}
