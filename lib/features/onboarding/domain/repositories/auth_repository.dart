import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../../data/models/referral_response_model.dart';
import '../../data/models/refresh_token_request_model.dart';
import '../../data/models/refresh_token_response_model.dart';
import '../../data/models/send_otp_request_model.dart';
import '../../data/models/sent_otp_response_model.dart';
import '../../data/models/verify_otp_request_model.dart';
import '../../data/models/verify_otp_response_model.dart';
import '../entities/app_init_entity.dart';
import '../entities/faq_entity.dart';
import '../entities/tnc_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, SendOtpResponseModel>> sendOtp(SendOtpRequestModel request);
  Future<Either<Failure, VerifyOtpResponseModel>> verifyOtp(VerifyOtpRequestModel request);
  Future<Either<Failure, SendOtpResponseModel>> resendOtp(SendOtpRequestModel request);
  Future<Either<Failure, RefreshTokenResponseModel>> refreshToken( RefreshTokenRequestModel request);
  Future<Either<Failure, ReferralResponseModel>> validateReferralCode(String referralCode);
  Future<Either<Failure, List<FaqEntity>>> getFaqs();
  Future<Either<Failure, List<TncEntity>>> getTermsAndConditions();
  Future<Either<Failure, AppInitEntity>> getAppInit();
}