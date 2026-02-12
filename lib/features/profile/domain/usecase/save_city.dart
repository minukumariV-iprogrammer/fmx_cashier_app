import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../entities/city_entity.dart';
import '../repositories/profile_repository.dart';

class SaveCity {
  final ProfileRepository repository;

  SaveCity(this.repository);

  Future<Either<Failure, String>> call(CityEntity city) async {
    final readData = sl<ReadSecureDataUseCase>();
    final useId = await readData(key: SharedPreferenceKeys.userId);
    final newUser = await readData(key: SharedPreferenceKeys.newUserKey);
    var newUserTemp = false;
    if (newUser == 'false' || newUser == null) {
      newUserTemp = false;
    } else {
      newUserTemp = true;
    }
    return await repository.saveCity(useId ?? "",newUserTemp ,city);
  }
}