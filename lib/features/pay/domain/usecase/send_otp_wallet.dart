import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/otp_entity.dart';
import '../repositories/pay_repository.dart';

class SendOtpWalletUseCase {
  final PayRepository repository;
  SendOtpWalletUseCase(this.repository);

  Future<Either<Failure, OtpEntity>> call(String cardOtpAction) async => await repository.sentOtp(cardOtpAction);
}