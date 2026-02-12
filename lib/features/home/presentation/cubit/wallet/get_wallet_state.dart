part of 'get_wallet_cubit.dart';

@immutable
sealed class GetWalletState {}

final class GetWalletInitial extends GetWalletState {}

class GetWalletLoadingState extends GetWalletState {}

class GetWalletSuccessState extends GetWalletState {
  final WalletEntity walletEntity;

  GetWalletSuccessState(this.walletEntity);
}

class GetWalletErrorState extends GetWalletState {}
