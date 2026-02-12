import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/network/api_constants.dart';
import '../../../../pay/domain/entities/transfer_entity.dart';
import '../../../../pay/domain/usecase/pay_merchant.dart';
import '../../../../pay/domain/usecase/verify_otp_wallet.dart';
import '../../../data/models/send_otp_request_model.dart';
import '../../../data/models/verify_otp_request_model.dart';
import '../../../domain/usecase/resend_otp_usecase.dart';
import '../../../domain/usecase/verify_otp_usecase.dart';

part 'otp_event.dart';
part 'otp_state.dart';

class OtpBloc extends Bloc<OtpEvent, OtpState> {
  final VerifyOtpUseCase _verifyOtpUseCase;
  final ResendOtpUseCase _resendOtpUseCase;
  final VerifyOtpWalletUseCase _verifyOtpWalletUseCase;
  final PayMerchantUseCase _payMerchantUseCase;
  Timer? _activeTimer;

  static const int _shortResendInterval = 30;
  static const int _longCooldownInterval = 15 * 60;
  static const int _maxResendAttemptsInCycle = 2;

  OtpBloc({
    required String phoneNumber,
    required String? referralCode,
    required VerifyOtpUseCase verifyOtpUseCase,
    required ResendOtpUseCase resendOtpUseCase,
    required VerifyOtpWalletUseCase verifyOtpWalletUseCase,
    required PayMerchantUseCase payMerchantUseCase,
  })  : _verifyOtpUseCase = verifyOtpUseCase,
        _resendOtpUseCase = resendOtpUseCase,
        _verifyOtpWalletUseCase = verifyOtpWalletUseCase,
        _payMerchantUseCase = payMerchantUseCase,
        super(OtpState(
          phoneNumber: phoneNumber,
          referralCode: referralCode)) {
    on<OtpChanged>(_onOtpChanged);
    on<OtpSubmitted>(_onOtpSubmitted);
    on<ResendOtpRequested>(_onResendOtpRequested);
    on<OtpTimerTicked>(_onOtpTimerTicked);
    on<ReSet>(_onReSet);
    _startActiveTimer();
  }

  void _startActiveTimer() {
    _activeTimer?.cancel();

    final currentInitialDuration = state.isInLongCooldown ? _longCooldownInterval : _shortResendInterval;
    if (state.timerDurationRemaining == 0 && !state.isResendAllowed) {
      emit(state.copyWith(
          timerDurationRemaining: currentInitialDuration,
          isResendAllowed: false,
          status: OtpStatus.initial,
          removeErrorMessage: true));
    } else {
      emit(state.copyWith(
          isResendAllowed: false,
          status: OtpStatus.initial,
          removeErrorMessage: true));
    }


    _activeTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.timerDurationRemaining > 0) {
        add(OtpTimerTicked(state.timerDurationRemaining - 1));
      } else { // Timer reached 0
        timer.cancel();
        if (state.isInLongCooldown) {
          // Long cooldown finished, reset everything for a new short cycle
          if (kDebugMode) print("OtpBloc: Long cooldown finished. Resetting to short cycle.");
          emit(state.copyWith(
            isInLongCooldown: false,
            resendAttemptCount: 0, // Reset attempts
            isResendAllowed: false, // Will start short timer, then enable
            timerDurationRemaining: _shortResendInterval,
          ));
          _startActiveTimer(); // Start the new short timer cycle
        } else { // Short timer finished
          if (state.resendAttemptCount < _maxResendAttemptsInCycle) {
            if (kDebugMode) print("OtpBloc: Short timer finished. Enabling resend. Attempts: ${state.resendAttemptCount}");
            emit(state.copyWith(isResendAllowed: true, timerDurationRemaining: 0));
          } else {
            // Max attempts for short cycle reached, transition to long cooldown
            if (kDebugMode) print("OtpBloc: Short timer finished. Max attempts for cycle reached (${state.resendAttemptCount}). Starting long cooldown.");
            emit(state.copyWith(
              isInLongCooldown: true,
              isResendAllowed: false,
              timerDurationRemaining: _longCooldownInterval,
              // resendAttemptCount remains at _maxResendAttemptsInCycle to indicate this phase
            ));
            _startActiveTimer(); // Start the long cooldown timer
          }
        }
      }
    });
  }

  void _onOtpTimerTicked(OtpTimerTicked event, Emitter<OtpState> emit) {
    emit(state.copyWith(timerDurationRemaining: event.duration));
  }

  void _onOtpChanged(OtpChanged event, Emitter<OtpState> emit) {
    final isComplete = event.otp.length == 6;
    emit(state.copyWith(
      otp: event.otp,
      isOtpComplete: isComplete,
      status: OtpStatus.initial,
      removeErrorMessage: true,
    ));
  }

  Future<void> _onOtpSubmitted(OtpSubmitted event, Emitter<OtpState> emit) async {
    if (!state.isOtpComplete) return;
    emit(state.copyWith(status: OtpStatus.loading, removeErrorMessage: true));

    if(event.type == "login"){
      final result = await _verifyOtpUseCase(VerifyOtpRequestModel(
          portal: ApiConstants.customer, otp: state.otp, phone: state.phoneNumber));

      result.fold(
            (failure) {
          if (kDebugMode) print('OTP Verification Failed: ${failure.message}');
          if (failure.message.toLowerCase().contains('Invalid OTP')){
            emit(state.copyWith(status: OtpStatus.failure, errorMessage: "The OTP you entered is invalid. Please request a new one to continue."));
          }else{
            emit(state.copyWith(status: OtpStatus.failure, errorMessage: failure.message,));
          }
        },
            (response) { // Success - response contains VerifyOtpResponseModel
          if (kDebugMode) print('OTP Verified: ${state.otp} for ${state.phoneNumber}');
          final isNewUser = response.data?.newUser ?? false;
          _activeTimer?.cancel(); // Stop any active timers
          emit(state.copyWith(
            status: OtpStatus.success,
            isResendAllowed: false, // No more resends needed
            isInLongCooldown: false, // Not in cooldown
            timerDurationRemaining: 0, // Timer effectively stopped
            isNewUser: isNewUser, // Store newUser flag from API response
          ));
        },
      );
    }else if(event.type == 'kyc'){
      final result = await _verifyOtpWalletUseCase(event.otpRequestId ?? "",state.otp);
      result.fold(
            (failure) {
          if (kDebugMode) print('OTP Verification Failed: ${failure.message}');
          if (failure.message.toLowerCase().contains('Invalid OTP')){
            emit(state.copyWith(status: OtpStatus.failure, errorMessage: "The OTP you entered is invalid. Please request a new one to continue."));
          }else{
            emit(state.copyWith(status: OtpStatus.failure, errorMessage: failure.message,));
          }
        },
            (_) { // Success
          if (kDebugMode) print('OTP Verified: ${state.otp} for ${state.phoneNumber}');
          _activeTimer?.cancel(); // Stop any active timers
          emit(state.copyWith(
            status: OtpStatus.success,
            isResendAllowed: false, // No more resends needed
            isInLongCooldown: false, // Not in cooldown
            timerDurationRemaining: 0, // Timer effectively stopped
          ));
        },
      );
    }else if(event.type == 'transaction'){
      final entity = TransferEntity(
          merchantDetailId: event.merchantDetailId ?? "",
          amount: num.parse(event.amount ?? '0'),
          otp: state.otp, otpReferenceId: event.otpRequestId ?? "",
          otpMedium: "MOBILE",
          productCode: "DEFAULT",
          remarks: "Payment towards merchant"
      );
      final result = await _payMerchantUseCase(entity);
      result.fold(
            (failure) {
              emit(state.copyWith(status: OtpStatus.failure, errorMessage: "Something went wrong."));
            },
            (success) {
              emit(state.copyWith(status: OtpStatus.success,));
            }
      );
    }
  }

  Future<void> _onResendOtpRequested(ResendOtpRequested event, Emitter<OtpState> emit) async {
    // Can only resend if allowed by the current state (timer up, not in loading)
    if (!state.isResendAllowed || state.isInLongCooldown) {
      // isInLongCooldown check here is a bit redundant if isResendAllowed is managed correctly,
      // as isResendAllowed should be false during an active long cooldown timer.
      if (kDebugMode) print('Resend OTP blocked: isResendAllowed=${state.isResendAllowed}, isInLongCooldown=${state.isInLongCooldown}');
      return;
    }

    emit(state.copyWith(status: OtpStatus.resendLoading, isResendAllowed: false, removeErrorMessage: true));

    if(event.type == "login"){

      final result = await _resendOtpUseCase(SendOtpRequestModel(phone: state.phoneNumber,referralCode: state.referralCode));

      result.fold(
            (failure) {
          if (kDebugMode) print('Resend OTP Failed: ${failure.message}');
          // If resend API fails, allow user to try pressing "Resend OTP" again if conditions were met.
          // The timer was not running for this specific action if isResendAllowed was true.
          emit(state.copyWith(
              status: OtpStatus.failure,
              errorMessage: failure.message,
              isResendAllowed: true // Re-enable immediately as the API call failed, not the user's fault for this attempt
          ));
        },
            (success) { // OTP Resent Successfully by API
          final newAttemptCount = state.resendAttemptCount + 1;
          if (kDebugMode) print('OTP Resent via API for: ${state.phoneNumber} - New Attempt Count in Cycle: $newAttemptCount');

          if (newAttemptCount >= _maxResendAttemptsInCycle) {
            // Reached max attempts for the short cycle, transition to long cooldown
            emit(state.copyWith(
              status: OtpStatus.resent,
              otp: '', isOtpComplete: false, removeErrorMessage: true,
              resendAttemptCount: newAttemptCount, // Records that max attempts were hit
              isInLongCooldown: true, // Activate long cooldown
              isResendAllowed: false, // Disable resend during cooldown
              timerDurationRemaining: _longCooldownInterval, // Set duration for long cooldown
            ));
          } else {
            // Still within short cycle attempts
            emit(state.copyWith(
              status: OtpStatus.resent,
              otp: '', isOtpComplete: false, removeErrorMessage: true,
              resendAttemptCount: newAttemptCount,
              isInLongCooldown: false, // Ensure not in long cooldown
              isResendAllowed: false, // Disable resend as short timer will start
              timerDurationRemaining: _shortResendInterval, // Set duration for short timer
            ));
          }
          _startActiveTimer(); // Start the appropriate timer (short or long based on new state)
        },
      );
    }else if(event.type == 'kyc'){
      /*final result = await _verifyOtpWalletUseCase(event.otpRequestId ?? "",state.otp);
      result.fold(
              (failure) {
            if (kDebugMode) print('Resend OTP Failed: ${failure.message}');
            // If resend API fails, allow user to try pressing "Resend OTP" again if conditions were met.
            // The timer was not running for this specific action if isResendAllowed was true.
            emit(state.copyWith(
                status: OtpStatus.failure,
                errorMessage: failure.message,
                isResendAllowed: true // Re-enable immediately as the API call failed, not the user's fault for this attempt
            ));
          },
              (success) { // OTP Resent Successfully by API
            final newAttemptCount = state.resendAttemptCount + 1;
            if (kDebugMode) print('OTP Resent via API for: ${state.phoneNumber} - New Attempt Count in Cycle: $newAttemptCount');

            if (newAttemptCount >= _maxResendAttemptsInCycle) {
              // Reached max attempts for the short cycle, transition to long cooldown
              emit(state.copyWith(
                status: OtpStatus.resent,
                otp: '', isOtpComplete: false, removeErrorMessage: true,
                resendAttemptCount: newAttemptCount, // Records that max attempts were hit
                isInLongCooldown: true, // Activate long cooldown
                isResendAllowed: false, // Disable resend during cooldown
                timerDurationRemaining: _longCooldownInterval, // Set duration for long cooldown
              ));
            } else {
              // Still within short cycle attempts
              emit(state.copyWith(
                status: OtpStatus.resent,
                otp: '', isOtpComplete: false, removeErrorMessage: true,
                resendAttemptCount: newAttemptCount,
                isInLongCooldown: false, // Ensure not in long cooldown
                isResendAllowed: false, // Disable resend as short timer will start
                timerDurationRemaining: _shortResendInterval, // Set duration for short timer
              ));
            }
            _startActiveTimer(); // Start the appropriate timer (short or long based on new state)
          },
          );*/
    }else if(event.type == 'transaction'){

    }
  }

  @override
  Future<void> close() {
    _activeTimer?.cancel();
    return super.close();
  }

  FutureOr<void> _onReSet(ReSet event, Emitter<OtpState> emit) {
    emit(state.copyWith(errorMessage: null));
  }
}