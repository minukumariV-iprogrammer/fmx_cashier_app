import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/network/errors/failure.dart'; // Assuming NoParams is defined here
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../onboarding/data/models/logout_request_model.dart';
import '../repositories/profile_repository.dart';

class LogoutUseCase {
  final ProfileRepository repository;

  LogoutUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call() async {
    final readData = sl<ReadSecureDataUseCase>();
    final refreshToken = await readData(key: SharedPreferenceKeys.refreshTokenKey);
    final requestModel = LogoutRequestModel(portal: ApiConstants.customer,refreshToken: refreshToken);
    return await repository.logout(requestModel);
  }
}