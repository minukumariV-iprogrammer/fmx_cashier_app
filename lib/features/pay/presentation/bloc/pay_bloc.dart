import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../../onboarding/presentation/bloc/otp/otp_bloc.dart';
import '../../domain/usecase/create_wallet.dart';
import '../../domain/usecase/send_otp_wallet.dart';
import '../../domain/usecase/server_status.dart';

part 'pay_event.dart';
part 'pay_state.dart';

class PayBloc extends Bloc<PayEvent, PayState> {
  final CreateWalletUseCase createWalletUseCase;
  final SendOtpWalletUseCase sendOtpWalletUseCase;
  final ServerStatusUseCase serverStatusUseCase;
  PayBloc({
    required this.createWalletUseCase,
    required this.sendOtpWalletUseCase,
    required this.serverStatusUseCase,
  }) : super(PayInitial()) {
    on<CoinValueChanged>((event, emit) => emit(_validate(state.copyWith(coinValue: event.coinValue), event.maxCoins)));
    on<CreateWallet>(_createUserWallet);
    on<SentOtp>(_sentOTP);
    on<ServerStatus>(_getServerStatus);
  }

  PayState _validate(PayState state, num maxCoins) {

    if (state.coinValue == null || state.coinValue!.isEmpty) {
      return state.copyWith(
        coinsError: ''
      );
    }

    final parsedValue = num.tryParse(state.coinValue!);

    if (parsedValue == null) {
      return state.copyWith(
        coinsError: "Invalid Coins",
      );
    }

    if (parsedValue < 100) {
      return state.copyWith(
        coinsError: "Minimum ₹100 required to redeem",
      );
    }

    if (parsedValue > maxCoins) {
      return state.copyWith(
        coinsError: "You can redeem a maximum of $maxCoins coins.",
      );
    }
    return state.copyWith(
      coinsError: '',
    );
  }

  Future<void> _createUserWallet(CreateWallet event, Emitter<PayState> emit) async {
    emit(state.copyWith(isWalletCreatingLoading: true));
    try {
      final result = await createWalletUseCase();
      result.fold(
            (failure) => emit(
              state.copyWith(isWalletCreatingLoading: false,createWalletError: failure.message)
            ),
          (success) async {
              final saveData = sl<SaveSecureDataUseCase>();
              await saveData(key: SharedPreferenceKeys.walletExists, value: "true");
              add(const SentOtp("ACTIVATE"));
          }
      );
    } catch (e) {
      emit(state.copyWith(isWalletCreatingLoading: false,createWalletError: e.toString()));
    }
  }

  FutureOr<void> _sentOTP(SentOtp event, Emitter<PayState> emit) async {
    emit(state.copyWith(isWalletCreatingLoading: true));
    try {
      final result = await sendOtpWalletUseCase(event.cardOtpAction);
      result.fold(
            (failure) => emit(
            state.copyWith(isWalletCreatingLoading: false,otpError: failure.message)
        ),
            (success) => emit(
            state.copyWith(isWalletCreatingLoading: false,otpSuccess: success.message,otpRequestId: success.otpRequestId)
        ),
      );
    } catch (e) {
      emit(state.copyWith(isWalletCreatingLoading: false,otpError: "Something went wrong."));
    }
  }

  Future<void> _getServerStatus(ServerStatus event, Emitter<PayState> emit) async {
    emit(state.copyWith(isStatusLoading: true));
    try {
      final result = await serverStatusUseCase();
      result.fold(
              (failure) => emit(
              state.copyWith(isStatusLoading: false,serverStatus: false)
          ),
              (success) async {
            emit(state.copyWith(isStatusLoading: false,serverStatus: true));
          }
      );
    } catch (e) {
      emit(state.copyWith(isStatusLoading: false,serverStatus: false));
    }
  }
}
