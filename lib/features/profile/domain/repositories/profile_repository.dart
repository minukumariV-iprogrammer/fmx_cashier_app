import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../../../onboarding/data/models/logout_request_model.dart';
import '../../../onboarding/data/models/logout_response_model.dart';
import '../entities/city_entity.dart';
import '../entities/save_profile_entity.dart';
import '../entities/user_profile.dart';

abstract class ProfileRepository {
  Future<Either<Failure, SaveProfileEntity>> saveProfile(String userId,UserProfile profile,String fromWhere);
  Future<Either<Failure, UserProfile>> getUserProfile(String userId);
  Future<Either<Failure, List<CityEntity>>> getCities();
  Future<Either<Failure, String>> saveCity(String userId,bool newUser,CityEntity city);
  Future<Either<Failure, LogoutResponseModel>> logout(LogoutRequestModel request);
  Future<Either<Failure, void>> deleteAccount(String userId);
}