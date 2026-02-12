import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../../upcoming_event/domain/entities/event_entity.dart';
import '../../../upcoming_event/domain/usecase/get_events.dart';

/// Cubit to handle home page spin dialog
/// Transaction notifications are handled globally in MyApp
class HomeDialogsCubit extends Cubit<HomeDialogsState> {
  HomeDialogsCubit() : super(HomeDialogsInitial());

  /// Check for spin dialog on home page
  Future<void> checkForDialogs() async {
    emit(HomeDialogsLoading());

    // Check for live spin
    final spinEvent = await _checkForLiveSpin();
    if (spinEvent != null) {
      emit(HomeDialogsShowSpin(spinEvent));
      return;
    }

    emit(HomeDialogsNone());
  }

  /// Check for live spin using existing GetEvents use case
  /// Only shows spins for user's default city, not for temporarily changed cities
  Future<EventEntity?> _checkForLiveSpin() async {
    final readData = sl<ReadSecureDataUseCase>();
    final saveData = sl<SaveSecureDataUseCase>();
    
    try {
      // Get user's default city (their original city, not the current viewing city)
      final userDefaultCityId = await readData(key: SharedPreferenceKeys.userDefaultCityId);
      
      // If user doesn't have a default city, they can't see spins
      if (userDefaultCityId == null || userDefaultCityId.isEmpty) {
        return null;
      }

      // Temporarily set currentCityId to userDefaultCityId to ensure API returns events
      // for the user's default city only (not for any city they temporarily switched to)
      final originalCurrentCityId = await readData(key: SharedPreferenceKeys.currentCityId);
      await saveData(key: SharedPreferenceKeys.currentCityId, value: userDefaultCityId);

      try {
        final getEvents = sl<GetEvents>();
        final result = await getEvents(GetEventsParams(eventType: 'upcoming', page: 1));

        return await result.fold(
          (failure) async => null,
          (events) async {
            // Find live spin events
            final liveSpinEvents = events
                .where((event) => event.type == 'spin' && event.status == 'live' && event.isPlayed == false)
                .toList();

            if (liveSpinEvents.isEmpty) return null;

            // Sort by date descending (latest first)
            liveSpinEvents.sort((a, b) => b.eventDate.compareTo(a.eventDate));

            // Find first un-dismissed spin
            for (final spinEvent in liveSpinEvents) {
              final wasDismissed = await readData(
                key: SharedPreferenceKeys.spinDialogDismissed(spinEvent.id),
              );
              if (wasDismissed != 'true') {
                return spinEvent;
              }
            }
            return null;
          },
        );
      } finally {
        // Restore the original currentCityId (if it was different from default)
        // This allows users to continue viewing content for their selected city
        if (originalCurrentCityId != null && originalCurrentCityId != userDefaultCityId) {
          await saveData(key: SharedPreferenceKeys.currentCityId, value: originalCurrentCityId);
        } else if (originalCurrentCityId == null || originalCurrentCityId.isEmpty) {
          // If there was no currentCityId, clear it to use default city
          await saveData(key: SharedPreferenceKeys.currentCityId, value: '');
        }
      }
    } catch (e) {
      return null;
    }
  }
}

/// States for home dialogs
sealed class HomeDialogsState {}

class HomeDialogsInitial extends HomeDialogsState {}

class HomeDialogsLoading extends HomeDialogsState {}

class HomeDialogsShowSpin extends HomeDialogsState {
  final EventEntity event;
  HomeDialogsShowSpin(this.event);
}

class HomeDialogsNone extends HomeDialogsState {}
