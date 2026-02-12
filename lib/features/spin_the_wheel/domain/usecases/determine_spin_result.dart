import 'dart:math';

import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/wheel_item_entity.dart';

class DetermineSpinResultParams {
  final List<WheelItemEntity> items;
  DetermineSpinResultParams(this.items);
}

class DetermineSpinResult implements UseCase<WheelItemEntity, DetermineSpinResultParams> {
  @override
  Future<Either<Failure, WheelItemEntity>> call(DetermineSpinResultParams params) async {
    if (params.items.isEmpty) {
      return const Left(SimpleFailure("No items to spin."));
    }
    // Example: Simple random selection. Replace with weighted random if using probabilities.
    final random = Random();
    final selectedItem = params.items[random.nextInt(params.items.length)];
    return Right(selectedItem);
  }
}