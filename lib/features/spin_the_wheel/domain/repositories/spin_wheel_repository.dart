
import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/prize_entity.dart';
import '../entities/spin_the_wheel_entity.dart';

abstract class SpinWheelRepository {
  Future<Either<Failure, SpinTheWheelEntity>> getWheelItemsAndQuestion(String spinId);
  Future<Either<Failure, String>> claimPrize(PrizeEntity prize);
}