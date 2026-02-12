import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'dart:convert';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/notification/models/notification_model.dart';
import '../../../../core/notification/notification_service.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/prize_entity.dart';
import '../../domain/entities/question_entity.dart';
import '../../domain/entities/spin_the_wheel_entity.dart';
import '../../domain/entities/wheel_item_entity.dart';
import '../../domain/usecases/determine_spin_result.dart';
import '../../domain/usecases/get_wheel_config.dart';
import '../../domain/usecases/submit_answer_and_get_prize.dart';

part 'spin_wheel_event.dart';
part 'spin_wheel_state.dart';

class SpinWheelBloc extends Bloc<SpinWheelEvent, SpinWheelState> {
  final GetWheelConfig getWheelConfig;
  final DetermineSpinResult determineSpinResult;
  final SubmitAnswerAndGetPrize submitAnswerAndGetPrize;

  SpinWheelBloc({
    required this.getWheelConfig,
    required this.determineSpinResult,
    required this.submitAnswerAndGetPrize,
  }) : super(SpinWheelInitial()) {
    on<LoadSpinWheelData>(_onLoadSpinWheelData);
    on<SpinWheelTapped>(_onSpinWheelTapped);
    on<WheelSpinCompleted>(_onWheelSpinCompleted);
    on<ProceedToQuestion>(_onProceedToQuestion);
    on<AnswerSubmitted>(_onAnswerSubmitted);
    on<SkipWheelTapped>((event, emit) => emit(SpinWheelSkipped()));
    on<PrizeDialogDismissed>((event, emit) => add(LoadSpinWheelData()));
  }

  Future<void> _onLoadSpinWheelData(
      LoadSpinWheelData event, Emitter<SpinWheelState> emit) async {
    emit(SpinWheelLoading());
    final failureOrConfig = await getWheelConfig(NoParams());
    failureOrConfig.fold(
          (failure) => emit(SpinWheelError(failure.toString())),
          (config) => emit(SpinWheelLoaded(
              items: config.items,
              questionEntity: config.items.question,
              status: config.status,
          )),
    );
  }

  Future<void> _onSpinWheelTapped(
      SpinWheelTapped event, Emitter<SpinWheelState> emit) async {
    if (state is SpinWheelLoaded) {
      final currentState = state as SpinWheelLoaded;
      if (currentState.isSpinning) return; // Prevent re-spinning
      final failureOrSelectedItem =
      await determineSpinResult(DetermineSpinResultParams(currentState.items.items));

      failureOrSelectedItem.fold(
            (failure) => emit(SpinWheelError(failure.toString())),
            (selectedItem) {
          final winnerIndex = currentState.items.items.indexOf(selectedItem);
          emit(currentState.copyWith(
            isSpinning: true,
            determinedWinner: selectedItem,
            winnerIndex: winnerIndex,
            status: currentState.status,
          ));
        },
      );
    }
  }

  Future<void> _onWheelSpinCompleted(
      WheelSpinCompleted event, Emitter<SpinWheelState> emit) async {
    if (state is SpinWheelLoaded) {
      final currentState = state as SpinWheelLoaded;
      await _markSpinAsPlayed();
      if (event.landedItem.value == 0) {
        emit(SpinWheelShowBetterLuck());
      } else {
        emit(currentState.copyWith(
          isSpinning: false,
          showWinnerAnimation: true,
          determinedWinner: event.landedItem,
          status: currentState.status,
        ));
      }
    }
  }
  
  /// Marks the current spin as played in secure storage
  Future<void> _markSpinAsPlayed() async {
    final readData = sl<ReadSecureDataUseCase>();
    final saveData = sl<SaveSecureDataUseCase>();
    
    final spinConfigId = await readData(key: SharedPreferenceKeys.spinConfigId);
    if (spinConfigId != null && spinConfigId.isNotEmpty) {
      await saveData(
        key: SharedPreferenceKeys.spinPlayed(spinConfigId),
        value: 'true',
      );
      // Also mark as dismissed so home dialog won't show
      await saveData(
        key: SharedPreferenceKeys.spinDialogDismissed(spinConfigId),
        value: 'true',
      );

      await _markSpinNotificationAsShown(spinConfigId);
    }
  }

  Future<void> _markSpinNotificationAsShown(String spinConfigId) async {
    try {
      final notificationService = sl<NotificationService>();
      final readData = sl<ReadSecureDataUseCase>();
      final notificationsJson = await readData(key: SharedPreferenceKeys.notifications);
      
      if (notificationsJson == null || notificationsJson.isEmpty) return;
      
      try {
        final List<dynamic> jsonList = jsonDecode(notificationsJson);

        for (final item in jsonList) {
          final notification = NotificationModel.fromJson(item);
          if (notification.notificationType == 'spin' && 
              notification.spinConfigId == spinConfigId &&
              notification.messageId != null &&
              !notification.isShown) {
            await notificationService.markNotificationAsShown(notification.messageId!);
            break;
          }
        }
      } catch (e) {
        if (kDebugMode) {
          print('Error parsing notifications: $e');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error marking spin notification as shown: $e');
      }
    }
  }

  void _onProceedToQuestion(
      ProceedToQuestion event, Emitter<SpinWheelState> emit) {
    if (state is SpinWheelLoaded) {
      final currentState = state as SpinWheelLoaded;
      if ((currentState.determinedWinner?.value ?? 0) > 0) {
        emit(SpinWheelShowQuestion(currentState.questionEntity,(currentState.determinedWinner?.value ?? 0).toString()));
      } else {
        emit(SpinWheelShowBetterLuck());
      }
    }
  }

  Future<void> _onAnswerSubmitted(
      AnswerSubmitted event, Emitter<SpinWheelState> emit) async {
    emit(SpinWheelLoading());
    final failureOrPrize = await submitAnswerAndGetPrize(
        SubmitAnswerParams(
            question: event.question,
            selectedOptionId: event.selectedOptionId,
            coinsValue: event.coinsValue));

    failureOrPrize.fold(
          (failure) =>  emit(SpinWheelShowBetterLuck()),
          (prize){
            final localPrize = PrizeEntity(value: num.parse(event.coinsValue), status: prize.status);
            if(prize.status == PrizeStatus.lost){
              emit(SpinWheelShowBetterLuck());
            }else{
              emit(SpinWheelShowPrize(localPrize));
            }
          }
    );
  }
}
