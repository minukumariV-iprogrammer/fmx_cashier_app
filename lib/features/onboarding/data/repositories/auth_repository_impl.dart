import 'dart:convert';

import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/token_service.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../domain/entities/app_init_entity.dart';
import '../../domain/entities/faq_entity.dart';
import '../../domain/entities/tnc_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasource/auth_remote_data_source.dart';
import '../models/referral_response_model.dart';
import '../models/refresh_token_request_model.dart';
import '../models/refresh_token_response_model.dart';
import '../models/send_otp_request_model.dart';
import '../models/sent_otp_response_model.dart';
import '../models/verify_otp_request_model.dart';
import '../models/verify_otp_response_model.dart';


class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final TokenService tokenService;
  final NetworkInfo networkInfo;


  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.tokenService,
    required this.networkInfo,});

  @override
  Future<Either<Failure, RefreshTokenResponseModel>> refreshToken(RefreshTokenRequestModel request) async {
    if (await networkInfo.isConnected) {
      try {
        final tokenPairModel = await remoteDataSource.refreshToken(request);
        return Right(tokenPairModel);
      } on ServerException {
        await tokenService.clearTokens();
        return const Left(RefreshTokenFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: "No internet connection"));
    }
  }

  @override
  Future<Either<Failure, SendOtpResponseModel>> resendOtp(SendOtpRequestModel request) async {
    if (await networkInfo.isConnected) {
      try {
        final response = await remoteDataSource.resendOtp(request);
        return Right(response);
      } on ServerException {
        return const Left(ServerFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: "No internet connection"));
    }
  }

  @override
  Future<Either<Failure, SendOtpResponseModel>> sendOtp(SendOtpRequestModel request) async {
    if (await networkInfo.isConnected) {
      try {
        final response = await remoteDataSource.sendOtp(request);
        return Right(response);
      } on ServerException {
        return const Left(ServerFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: "No internet connection"));
    }
  }

  @override
  Future<Either<Failure, VerifyOtpResponseModel>> verifyOtp(VerifyOtpRequestModel request) async {
    if (await networkInfo.isConnected) {
      try {
        final tokenPairModel = await remoteDataSource.verifyOtp(request);
        await tokenService.setTokens(
            accessToken: tokenPairModel.data?.accessToken ?? "",
            refreshToken: tokenPairModel.data?.refreshToken ?? "");
        await tokenService.setNewUserStatus(newUser: tokenPairModel.data?.newUser ?? false);

        final saveData = sl<SaveSecureDataUseCase>();
        await saveData(
            key: SharedPreferenceKeys.userId,
            value: tokenPairModel.data?.profile?.userRoles?.first.id ?? "");

        final userName  = '${tokenPairModel.data?.profile?.userDetails?.title ?? ""} ${tokenPairModel.data?.profile?.userDetails?.firstName ?? ""} ${tokenPairModel.data?.profile?.userDetails?.lastName ?? ""}';
        await saveData(key: SharedPreferenceKeys.userName, value: userName);

        await saveData(
            key: SharedPreferenceKeys.referralCode,
            value: tokenPairModel.data?.profile?.userDetails?.referralCode ?? "");

        await saveData(
            key: SharedPreferenceKeys.kycStatus,
            value: (tokenPairModel.data?.profile?.userDetails?.kycStatus ?? 0).toString());

        await saveData(
            key: SharedPreferenceKeys.walletExists,
            value: tokenPairModel.data?.profile?.userDetails?.walletExists.toString() ?? "false");

        await saveData(
            key: SharedPreferenceKeys.userEmail,
            value: tokenPairModel.data?.profile?.userDetails?.email ?? "");

        await saveData(
            key: SharedPreferenceKeys.userDateOfBirth,
            value: tokenPairModel.data?.profile?.userDetails?.dateOfBirth ?? "");

        await saveData(
            key: SharedPreferenceKeys.userPan,
            value: tokenPairModel.data?.profile?.userDetails?.pan ?? "");

        await saveData(
            key: SharedPreferenceKeys.userProfilePicture,
            value: tokenPairModel.data?.profile?.userDetails?.profilePicture ?? "");

        // Save default city (from onboarding - should never change)
        // Note: For new users, city might be empty initially and will be set when user selects city
        final defaultCityId = tokenPairModel.data?.profile?.userRoles?.first.cityId ?? "";
        final defaultCityName = tokenPairModel.data?.profile?.userRoles?.first.cityName ?? "";
        final defaultStateName = tokenPairModel.data?.profile?.userRoles?.first.stateName ?? "";
        // Note: stateId is not available in UserRoles, will be set when city is selected/changed
        final defaultStateId = ""; // Will be populated when user selects/changes city
        
        // Only save default city if it's not empty (user already has a city from backend)
        // If empty, default city will be set when user selects city during onboarding
        if (defaultCityId.isNotEmpty) {
          await saveData(
              key: SharedPreferenceKeys.userDefaultCityId,
              value: defaultCityId);
          await saveData(
              key: SharedPreferenceKeys.userDefaultCityName,
              value: defaultCityName);
          await saveData(
              key: SharedPreferenceKeys.userDefaultStateName,
              value: defaultStateName);
          await saveData(
              key: SharedPreferenceKeys.userDefaultStateId,
              value: defaultStateId);
          
          // Also save to current city (initialized from default)
          await saveData(
              key: SharedPreferenceKeys.currentCityId,
              value: defaultCityId);
          await saveData(
              key: SharedPreferenceKeys.currentCityName,
              value: defaultCityName);
          await saveData(
              key: SharedPreferenceKeys.currentStateName,
              value: defaultStateName);
          await saveData(
              key: SharedPreferenceKeys.currentStateId,
              value: defaultStateId);
          
          // Keep old keys for backward compatibility (will be deprecated)
          await saveData(
              key: SharedPreferenceKeys.userCityId,
              value: defaultCityId);
          await saveData(
              key: SharedPreferenceKeys.userCityName,
              value: defaultCityName);
          await saveData(
              key: SharedPreferenceKeys.userStateName,
              value: defaultStateName);
        }

        await saveData(
            key: SharedPreferenceKeys.userPhone,
            value: request.phone ?? "");

        return Right(tokenPairModel);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: "No internet connection"));
    }
  }

  @override
  Future<Either<Failure, ReferralResponseModel>> validateReferralCode(String referralCode) async {
    if (await networkInfo.isConnected) {
      try {
        final response = await remoteDataSource.validateReferralCode(referralCode);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: "No internet connection"));
    }
  }

  @override
  Future<Either<Failure, List<FaqEntity>>> getFaqs() async {
    if (await networkInfo.isConnected) {
      try {
        final response = await remoteDataSource.getFaqs();
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: "No internet connection"));
    }
  }

  @override
  Future<Either<Failure, List<TncEntity>>> getTermsAndConditions() async {
    final tncList = await _readTncList();
    if (tncList.isNotEmpty) {
      return Right(tncList);
    } else {
      if (await networkInfo.isConnected) {
        try {
          final remoteTnc = await remoteDataSource.getTermsAndConditions();
          await _saveTncList(remoteTnc);
          return Right(remoteTnc);
        } on ServerException catch (e) {
          return Left(ServerFailure(message: e.message));
        } on NetworkException {
          return const Left(NetworkFailure());
        } catch (e) {
          return const Left(ServerFailure());
        }
      } else {
        return const Left(NetworkFailure(message: 'No internet connection.'));
      }
    }
  }

  @override
  Future<Either<Failure, AppInitEntity>> getAppInit() async {
    if (await networkInfo.isConnected) {
      try {
        final response = await remoteDataSource.getAppInit();
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: "No internet connection"));
    }
  }
}

Future<void> _saveTncList(List<TncEntity> tncList) async{
  final tncListAsMap =
  tncList.map((tnc) => tnc.toJson()).toList();
  final tncListJson = jsonEncode(tncListAsMap);
  final saveData = sl<SaveSecureDataUseCase>();
  await saveData(key: SharedPreferenceKeys.tncList, value: tncListJson);
}

Future<List<TncEntity>> _readTncList() async {
  final readData = sl<ReadSecureDataUseCase>();
  final tncListJson = await readData(key: SharedPreferenceKeys.tncList);
  if (tncListJson != '' && tncListJson != null) {
    final List<dynamic> tncAsDynamic = jsonDecode(tncListJson);
    return tncAsDynamic
        .map((json) => TncEntity.fromJson(json))
        .toList();
  } else {
    return [];
  }
}