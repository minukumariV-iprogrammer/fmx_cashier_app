import 'package:flutter_bloc/flutter_bloc.dart';
part 'tab_state.dart';
class TabCubit extends Cubit<TabState> {
  TabCubit() : super(TabInitial(0));

  void changeTab(int index) {
    emit(TabInitial(index));
  }
}