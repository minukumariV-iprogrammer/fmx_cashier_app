import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../entities/wallet_entity.dart';
import '../repositories/home_repository.dart';

class GetWalletDetails {
  final HomeRepository repository;
  GetWalletDetails(this.repository);

  Future<Either<Failure, WalletEntity>> call() async {
    final readData = sl<ReadSecureDataUseCase>();
    final userId = await readData(key: SharedPreferenceKeys.userId);
    return await repository.getWalletDetails(userId ?? "");
  }
}