import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../repositories/profile_repository.dart';

class DeleteAccountUseCase {
  final ProfileRepository repository;

  DeleteAccountUseCase(this.repository);

  Future<Either<Failure, void>> call() async {
    final readData = sl<ReadSecureDataUseCase>();
    final userId = await readData(key: SharedPreferenceKeys.userId);
    
    if (userId == null || userId.isEmpty) {
      return const Left(ServerFailure(message: 'User ID not found'));
    }
    
    return await repository.deleteAccount(userId);
  }
}
