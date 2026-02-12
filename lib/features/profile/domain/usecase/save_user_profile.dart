
import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../entities/save_profile_entity.dart';
import '../entities/user_profile.dart';
import '../repositories/profile_repository.dart';

class SaveUserProfile {
  final ProfileRepository repository;

  SaveUserProfile(this.repository);

  Future<Either<Failure, SaveProfileEntity>> call(UserProfile profile,String fromWhere) async {
    final readData = sl<ReadSecureDataUseCase>();
    final useId = await readData(key: SharedPreferenceKeys.userId);
    return await repository.saveProfile(useId ?? "",profile,fromWhere);
  }
}