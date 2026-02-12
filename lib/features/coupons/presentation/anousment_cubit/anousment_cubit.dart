import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../domain/usecase/get_announcment.dart';

part 'anousment_state.dart';

class AnousmentCubit extends Cubit<AnousmentState> {
  final GetAnnouncment getAnnouncment;
  AnousmentCubit({required this.getAnnouncment}) : super(AnousmentInitial());

  Future<void> fetchAnnouncement() async {
    emit(AnnouncementLoadingState());
    try {
      final result = await getAnnouncment();
      result.fold(
              (failure) => emit(AnnouncementError()),
              (announcement) => emit(AnnouncementLoadedState(announcement: announcement))
      );

    } catch (e) {
      emit(AnnouncementError());
    }
  }
}
