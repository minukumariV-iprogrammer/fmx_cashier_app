import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../../onboarding/data/models/logout_request_model.dart';
import '../../../onboarding/data/models/logout_response_model.dart';
import '../../domain/entities/city_entity.dart';
import '../../domain/entities/save_profile_entity.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../source/profile_remote_data_source.dart';


class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  
  ProfileRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<CityEntity>>> getCities() async {
    if (await networkInfo.isConnected) {
      try {
        final remoteCities = await remoteDataSource.fetchCities();
        return Right(remoteCities);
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

  @override
  Future<Either<Failure, String>> saveCity(String userId,bool newUser,CityEntity city) async {
    if (await networkInfo.isConnected) {
      try {
        if(userId.isEmpty){
          return const Left(ServerFailure(message: 'User id is empty'));
        }else{
          final saveCity = await remoteDataSource.saveCity(userId,newUser,city);
          return Right(saveCity);
        }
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

  @override
  Future<Either<Failure, UserProfile>> getUserProfile(String userId) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteProfile = await remoteDataSource.getUserProfile(userId);
        if(remoteProfile.mobile == ""){
          return const Left(ServerFailure(message: 'Something went wrong.'));
        }else{
          return Right(remoteProfile);
        }
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message ?? 'A server error occurred.'));
      } on NetworkException {
        return const Left(NetworkFailure());
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: 'No internet connection.'));
    }
  }

  @override
  Future<Either<Failure, SaveProfileEntity>> saveProfile(String userId, UserProfile profile, String fromWhere) async {
    if (await networkInfo.isConnected) {
      try {
        final message = await remoteDataSource.saveUserProfile(userId, profile,fromWhere);
        return Right(message);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message ?? 'A server error occurred.'));
      } on NetworkException {
        return const Left(NetworkFailure());
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: 'No internet connection.'));
    }
  }

  @override
  Future<Either<Failure, LogoutResponseModel>> logout(LogoutRequestModel request) async {
    if (await networkInfo.isConnected) {
      try {
        final response = await remoteDataSource.logout(request);
        return Right(response);
      } on ServerException {
        return const Left(ServerFailure());
      } catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: "No internet connection"));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAccount(String userId) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.deleteAccount(userId);
        return const Right(null);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message ?? 'Failed to delete account'));
      } on NetworkException {
        return const Left(NetworkFailure());
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: "No internet connection"));
    }
  }
}