part of 'pay_bloc.dart';

abstract class PayEvent extends Equatable {
  const PayEvent();
}

class CoinValueChanged extends PayEvent {
  final String coinValue;
  final num maxCoins;
  const CoinValueChanged(this.coinValue, this.maxCoins);

  @override
  List<Object> get props => [coinValue];
}

class CreateWallet extends PayEvent {
  const CreateWallet();
  @override
  List<Object> get props => [];
}

class SentOtp extends PayEvent {
  final String cardOtpAction;
  const SentOtp(this.cardOtpAction);
  @override
  List<Object> get props => [cardOtpAction];
}

class ServerStatus extends PayEvent {
  const ServerStatus();
  @override
  List<Object> get props => [];
}

