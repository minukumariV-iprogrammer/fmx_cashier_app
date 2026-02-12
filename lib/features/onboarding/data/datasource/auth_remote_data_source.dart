import 'dart:io';

import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/handle_api_call.dart';
import '../../domain/entities/app_init_entity.dart';
import '../../domain/entities/tnc_entity.dart';
import '../models/app_init_request_model.dart';
import '../models/faq_model.dart';
import '../models/referral_response_model.dart';
import '../models/refresh_token_request_model.dart';
import '../models/refresh_token_response_model.dart';
import '../models/send_otp_request_model.dart';
import '../models/sent_otp_response_model.dart';
import '../models/verify_otp_request_model.dart';
import '../models/verify_otp_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<SendOtpResponseModel> sendOtp(SendOtpRequestModel requestModel);
  Future<VerifyOtpResponseModel> verifyOtp(VerifyOtpRequestModel requestModel);
  Future<SendOtpResponseModel> resendOtp(SendOtpRequestModel requestModel); // Note: Reusing SendOtpResponseModel here
  Future<RefreshTokenResponseModel> refreshToken(RefreshTokenRequestModel requestModel);
  Future<ReferralResponseModel> validateReferralCode(String referralCode);
  Future<List<FaqModel>> getFaqs();

  Future<List<TncEntity>> getTermsAndConditions();
  Future<AppInitEntity> getAppInit();

}

// Implementation
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiService _apiService;

  AuthRemoteDataSourceImpl(this._apiService);

  @override
  Future<SendOtpResponseModel> sendOtp(SendOtpRequestModel requestModel) async => handleApiCall(_apiService.sendOtp(requestModel));

  @override
  Future<VerifyOtpResponseModel> verifyOtp(VerifyOtpRequestModel requestModel) async => handleApiCall(_apiService.verifyOtp(requestModel));

  @override
  Future<SendOtpResponseModel> resendOtp(SendOtpRequestModel requestModel) async => handleApiCall(_apiService.resendOtp(requestModel));

  @override
  Future<RefreshTokenResponseModel> refreshToken(RefreshTokenRequestModel requestModel) async => handleApiCall(_apiService.refreshToken(requestModel));

  @override
  Future<ReferralResponseModel> validateReferralCode(String referralCode) async => await handleApiCall( _apiService.checkReferralCode(referralCode));

  @override
  Future<List<FaqModel>> getFaqs() async {
    try {
      final response = await handleApiCall(_apiService.faqList());
      if (response.success == true) {
        return response.data;
      } else {
        throw ServerException(message: response.message);
      }
    } catch (e) {
      throw ServerException(message: 'Failed to fetch FAQs: $e');
    }
  }

  @override
  Future<List<TncEntity>> getTermsAndConditions() async {
    const type = "SERVICEPROVIDER,MARKETPLACE,JOB";
    final response = await handleApiCall(_apiService.getTc(type));
    if(response.success == true){
      final tncList = <TncEntity>[];
      for(var tnc in response.data ?? []){
        tncList.add(TncEntity(
          type: tnc.type ?? "",
          description: tnc.description ?? "",
        ));
      }
      return tncList;
    }
    else{
      return [];
    }

  }
  @override
  Future<AppInitEntity> getAppInit() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final version = packageInfo.version;
      final buildNumber = packageInfo.buildNumber;
      final request = AppInitRequestModel(
        platform: Platform.isAndroid ? "android" : "ios",
        currentVersion: version,
      );

      final response = await handleApiCall(_apiService.appVersion(request));

      if (response.success == true) {
        return AppInitEntity(
          status: response.data?.status ?? "",
          appVersion: response.data?.latestVersion ?? "",
          termAndConditionsUrl: ApiConstants.s3BucketPathWithoutSlash + (response.data?.termAndConditions ?? ""),
        );
      } else {
        throw ServerException(message: response.message ?? "Unknown error occurred");
      }
    } catch (e) {
      // Refined the error message to be more specific to this function's purpose
      throw ServerException(message: 'Failed to initialize app: $e');
    }
  }
}


