import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/spin_the_wheel_entity.dart';
import '../repositories/spin_wheel_repository.dart';

class GetWheelConfigResult {
  final SpinTheWheelEntity items;
  final String status;
  GetWheelConfigResult({required this.items,required this.status});
}

class GetWheelConfig implements UseCase<GetWheelConfigResult, NoParams> {
  final SpinWheelRepository spinWheelRepository;

  GetWheelConfig(this.spinWheelRepository);

  @override
  Future<Either<Failure, GetWheelConfigResult>> call(NoParams params) async {
    final readData = sl<ReadSecureDataUseCase>();
    final spinId = await readData(key: SharedPreferenceKeys.spinConfigId);
    final itemsEither = await spinWheelRepository.getWheelItemsAndQuestion(spinId ?? "");
    return itemsEither.fold(
          (failure) => Left(failure),
          (items) => Right(GetWheelConfigResult(
              items: items,
              status: items.status,
          )),
    );
  }
}