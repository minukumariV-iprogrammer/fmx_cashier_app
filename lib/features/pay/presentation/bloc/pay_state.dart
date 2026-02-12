part of 'pay_bloc.dart';

@immutable
class PayState extends Equatable {
  final  String? coinValue;
  final String? coinsError;
  final OtpStatus status;
  final bool? serverStatus;
  final bool? isWalletCreatingLoading;
  final bool? isStatusLoading;
  final String? createWalletError;
  final String? createWalletSuccess;
  final String? otpError;
  final String? otpSuccess;
  final String? otpRequestId;




  const PayState({
    this.coinValue,
    this.coinsError,
    this.status = OtpStatus.initial,
    this.serverStatus,
    this.isWalletCreatingLoading,
    this.isStatusLoading,
    this.createWalletError,
    this.createWalletSuccess,
    this.otpError,
    this.otpSuccess,
    this.otpRequestId,
  });

  @override
  List<Object?> get props => [
    coinValue,
    coinsError,
    status,
    isWalletCreatingLoading,
    isStatusLoading,
    serverStatus,
    createWalletError,
    createWalletSuccess,
    otpError,
    otpSuccess,
    otpRequestId,
  ];

  bool isFormValid() => coinValue != null && coinValue!.isNotEmpty && coinsError == null;

  PayState copyWith({
    String? coinValue,
    String? coinsError,
    OtpStatus? status,
    bool? isWalletCreatingLoading,
    bool? isStatusLoading,
    bool? serverStatus,
    String? createWalletError,
    String? createWalletSuccess,
    String? otpError,
    String? otpSuccess,
    String? otpRequestId,
  }) => PayState(
    coinValue: coinValue ?? this.coinValue,
    coinsError: coinsError ?? this.coinsError,
    status: status ?? this.status,
    isWalletCreatingLoading: isWalletCreatingLoading ?? this.isWalletCreatingLoading,
    isStatusLoading: isStatusLoading ?? this.isStatusLoading,
    serverStatus: serverStatus ?? this.serverStatus,
    createWalletError: createWalletError,
    createWalletSuccess: createWalletSuccess,
    otpError: otpError,
    otpSuccess: otpSuccess,
    otpRequestId: otpRequestId,
  );
}

final class PayInitial extends PayState {}
