
import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../repositories/home_repository.dart';

class SaveNewFcmToken {
  final HomeRepository repository;

  SaveNewFcmToken(this.repository);

  Future<Either<Failure, String>> call() async {
    final readData = sl<ReadSecureDataUseCase>();
    final useId = await readData(key: SharedPreferenceKeys.userId);
    final fcmToken = await readData(key: SharedPreferenceKeys.fcmToken);
    return await repository.saveNewFcmToken(fcmToken ?? "",useId ?? "");
  }
}