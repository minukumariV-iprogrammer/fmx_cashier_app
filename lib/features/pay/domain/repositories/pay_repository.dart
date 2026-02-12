import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/otp_entity.dart';
import '../entities/transfer_entity.dart';

abstract class PayRepository {
  Future<Either<Failure, String>> createWallet();
  Future<Either<Failure, OtpEntity>> sentOtp(String cardOtpAction);
  Future<Either<Failure, String>> verifyOtpWallet(String otpRequestId,String otp);
  Future<Either<Failure, String>> payMerchant(TransferEntity entity);
  Future<Either<Failure, String>> serverStatus();
}
