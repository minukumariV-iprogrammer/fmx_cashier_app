import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/network/errors/failure.dart';
import '../../data/models/referral_response_model.dart';
import '../repositories/auth_repository.dart';

abstract class ReferralCodeUseCase {
  Future<Either<Failure, ReferralResponseModel>> call(String referralCode);
}

class ReferralCode implements ReferralCodeUseCase {
  final AuthRepository repository;

  ReferralCode(this.repository);

  @override
  Future<Either<Failure, ReferralResponseModel>> call(String referralCode) async {
    if (kDebugMode) {
      print('Validating referral code');
    }
    return await repository.validateReferralCode(referralCode);
  }
}