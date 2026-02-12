import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../repositories/pay_repository.dart';

class VerifyOtpWalletUseCase {
  final PayRepository repository;
  VerifyOtpWalletUseCase(this.repository);

  Future<Either<Failure, String>> call(String otpRequestId,String otp) async => await repository.verifyOtpWallet(otpRequestId,otp);
}