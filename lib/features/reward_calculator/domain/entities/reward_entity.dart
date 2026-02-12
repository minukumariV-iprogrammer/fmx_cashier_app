import 'package:equatable/equatable.dart';

class RewardEntity extends Equatable{
  final num mrp;
  final num faydaCoupons;
  final num faydaCoins;

  const RewardEntity({
    required this.mrp,
    required this.faydaCoupons,
    required this.faydaCoins,
  });

  @override
  List<Object> get props => [mrp,faydaCoupons,faydaCoins];
}