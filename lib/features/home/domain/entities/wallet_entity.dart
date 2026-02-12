import 'package:equatable/equatable.dart';

class WalletEntity extends Equatable {
  final String userName;
  final String cityName;
  final String profileImage;
  final num faydaCoupons;
  final num faydaCoins;
  final num lifetimeCash;
  final num currentLockedCoins;
  final num otbBalance;
  final DateTime? coinsExpiryDate;

  const WalletEntity({
    required this.userName,
    required this.cityName,
    required this.profileImage,
    required this.faydaCoupons,
    required this.faydaCoins,
    required this.lifetimeCash,
    required this.currentLockedCoins,
    required this.otbBalance,
    required this.coinsExpiryDate,
  });

  @override
  List<Object?> get props => [
    userName,
    cityName,
    profileImage,
    faydaCoupons,
    faydaCoins,
    lifetimeCash,
    currentLockedCoins,
    otbBalance,
    coinsExpiryDate,
  ];
}
