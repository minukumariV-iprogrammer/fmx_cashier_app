
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'tab_event_state.dart';

class TabEventCubit extends Cubit<TabEventState> {
  TabEventCubit() : super(TabEventInitial(0));
  void changeTab(int index) {
    emit(TabEventInitial(index));
  }
}