import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

import '../../../../config/flavor_config.dart';
import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../data/models/send_otp_request_model.dart';
import '../repositories/auth_repository.dart';

abstract class SendOtpUseCase {
  Future<Either<Failure, void>> call(SendOtpRequestModel request);
}

class SendOtp implements SendOtpUseCase {
  final AuthRepository repository;

  SendOtp(this.repository);

  @override
  Future<Either<Failure, void>> call(SendOtpRequestModel request) async {
    if (kDebugMode) {
      print('SendOtp UseCase: Calling repository to send OTP to ${request.phone}');
    }
    final originalPhoneNumber = request.phone ?? "";
    var processedPhoneNumber = originalPhoneNumber.trim();

    if (processedPhoneNumber.startsWith("+91")) {
      processedPhoneNumber = processedPhoneNumber.substring(3).trim();
    }
    final readData = sl<ReadSecureDataUseCase>();
    final fcmToken = await readData.call(key: SharedPreferenceKeys.fcmToken);
    final requestToSend = SendOtpRequestModel(
      referralCode: request.referralCode,
      phone: processedPhoneNumber,
      projectId: FlavorConfig.isDevelopment() || FlavorConfig.isStaging() ? "faydamx-debug" : "faydamx-prod",
      fcmToken: fcmToken,
      platform: Platform.isIOS ? 'ios': 'android',
    );
    return await repository.sendOtp(requestToSend);
  }
}
