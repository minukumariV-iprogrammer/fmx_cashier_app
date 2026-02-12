import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../config/flavor_config.dart';
import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../data/models/verify_otp_request_model.dart';
import '../../data/models/verify_otp_response_model.dart';
import '../repositories/auth_repository.dart';

abstract class VerifyOtpUseCase {
  Future<Either<Failure, VerifyOtpResponseModel>> call(VerifyOtpRequestModel request);
}

class VerifyOtp implements VerifyOtpUseCase {
  final AuthRepository repository;

  VerifyOtp(this.repository);

  @override
  Future<Either<Failure, VerifyOtpResponseModel>> call(VerifyOtpRequestModel request) async {
    if (request.otp?.length != 6) {
      return const Left(ValidationFailure("OTP must be 6 digits."));
    }
    final originalPhoneNumber = request.phone ?? "";
    var processedPhoneNumber = originalPhoneNumber.trim();

    if (processedPhoneNumber.startsWith("+91")) {
      processedPhoneNumber = processedPhoneNumber.substring(3).trim();
    }
    final readData = sl<ReadSecureDataUseCase>();
    final fcmToken = await readData.call(key: SharedPreferenceKeys.fcmToken);
    final requestToSend = VerifyOtpRequestModel(
        otp: request.otp,
        portal: request.portal,
        phone: processedPhoneNumber,
        projectId: FlavorConfig.isDevelopment() || FlavorConfig.isStaging() ? "faydamx-debug" : "faydamx-prod",
        fcmToken: fcmToken,
        platform: Platform.isIOS ? 'ios': 'android',
    );
    return await repository.verifyOtp(requestToSend);
  }
}