import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/validators/validators.dart';
import '../../../data/models/send_otp_request_model.dart';
import '../../../domain/usecase/referral_code_usecase.dart';
import '../../../domain/usecase/send_otp_usecase.dart';
import '../../enums/login_status.dart';
import '../../enums/referral_validation_status.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final SendOtpUseCase _sendOtpUseCase;
  final ReferralCodeUseCase _referralCodeUseCase;

  LoginBloc({
    required SendOtpUseCase sendOtpUseCase,
    required ReferralCodeUseCase referralCodeUseCase,
  })  : _sendOtpUseCase = sendOtpUseCase,
        _referralCodeUseCase = referralCodeUseCase,
        super(const LoginState()) {
    on<CountryChanged>(_onCountryChanged);
    on<LocalPhoneNumberChanged>(_onLocalPhoneNumberChanged);
    on<SendOtpButtonPressed>(_onSendOtpButtonPressed);
    on<ReferralCodeChanged>(_onReferralCodeChanged, transformer: restartable(),);
    on<LoginStatusReset>(_onLoginStatusReset);
  }

  void _onLoginStatusReset(
      LoginStatusReset event,
      Emitter<LoginState> emit,
      ) {
    emit(state.copyWith(status: LoginStatus.initial));
  }
  void _onCountryChanged(CountryChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(
      countryDialCode: event.countryDialCode,
      countryISOCode: event.countryISOCode,
      status: LoginStatus.initial,
      clearErrorMessage: true,
    ));
    if (state.localPhoneNumber.isNotEmpty) {
      final isValid = Validators.validatePhoneNumber(state.localPhoneNumber) == null;
      emit(state.copyWith(isPhoneNumberValid: isValid));
    }
  }

  void _onLocalPhoneNumberChanged(LocalPhoneNumberChanged event, Emitter<LoginState> emit) {
    final isValidFormat = Validators.validatePhoneNumber(event.localPhoneNumber) == null;
    emit(state.copyWith(
      localPhoneNumber: event.localPhoneNumber,
      isPhoneNumberValid: isValidFormat,
      isPhoneNumberValidMessage : Validators.validatePhoneNumber(event.localPhoneNumber),
      status: LoginStatus.initial,
      clearErrorMessage: true,
    ));
  }

  Future<void> _onReferralCodeChanged(ReferralCodeChanged event, Emitter<LoginState> emit) async {
    final newCode = event.referralCode.trim();

    // If the code is now empty, reset to the initial state.
    if (newCode.isEmpty) {
      emit(state.copyWith(
        referralCode: '',
        referralCodeStatus: ReferralValidationStatus.initial,
        clearReferralCodeMessage: true,
      ));
      return;
    }
    emit(state.copyWith(
        referralCode: newCode,
        referralCodeStatus: ReferralValidationStatus.initial,
        clearReferralCodeMessage: true
    ));

    if(newCode.isEmpty){
      return;
    }

    if (newCode.length != 6) {
      if(newCode.isEmpty){
        return;
      }else{
        emit(state.copyWith(
          referralCodeStatus: ReferralValidationStatus.invalid,
          referralCodeMessage: "Referral code must be 6 characters long"
        ));
        return;
      }
    }

    emit(state.copyWith(
      referralCodeStatus: ReferralValidationStatus.loading,
    ));

    final failureOrSuccess = await _referralCodeUseCase(newCode);
    if (state.referralCode != newCode) return;

    failureOrSuccess.fold(
          (failure) {
        emit(state.copyWith(
          referralCodeStatus: ReferralValidationStatus.apiError,
          referralCodeMessage: failure.message,
        ));
      },
          (result) {
        if ((result.data?.exists ?? false) ?? false) {
          emit(state.copyWith(
            referralCodeStatus: ReferralValidationStatus.valid,
            referralCodeMessage: "Referral code applied successfully.",
          ));
        } else {
          emit(state.copyWith(
            referralCodeStatus: ReferralValidationStatus.invalid,
            referralCodeMessage: "Please enter a valid referral code.",
          ));
        }
      },
    );
  }

  Future<void> _onSendOtpButtonPressed(SendOtpButtonPressed event, Emitter<LoginState> emit) async {
    if (!state.isSubmissionAllowed) {
      emit(state.copyWith(status: LoginStatus.failure, errorMessage: "Please fix the errors before proceeding."));
      return;
    }

    emit(state.copyWith(status: LoginStatus.loading, clearErrorMessage: true));

    final fullPhoneNumberForOtp = "${state.countryDialCode}${state.localPhoneNumber}";
    if (kDebugMode) {
      print('BLoC: Preparing to send OTP to: $fullPhoneNumberForOtp');
      if(state.referralCode.isNotEmpty && state.referralCodeStatus == ReferralValidationStatus.valid) {
        print('BLoC: With referral code: ${state.referralCode}');
      }
    }
    final result = await _sendOtpUseCase(SendOtpRequestModel(phone: fullPhoneNumberForOtp,referralCode: state.referralCode));
    result.fold(
          (failure) {
        emit(state.copyWith(
          status: LoginStatus.failure,
          errorMessage: failure.message,
        ));
      },
          (_) {
        emit(state.copyWith(status: LoginStatus.otpSent));
      },
    );
  }
}