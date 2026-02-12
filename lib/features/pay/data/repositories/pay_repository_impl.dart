import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/otp_entity.dart';
import '../../domain/entities/transfer_entity.dart';
import '../../domain/repositories/pay_repository.dart';
import '../datasource/pay_data_source.dart';

class PayRepositoryImpl implements PayRepository {
  final PayDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  PayRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, String>> createWallet() async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.createWallet();
        return Right(remoteData);
      } on ServerException catch(e) {
        return Left(ServerFailure(message: e.message ?? 'A server error occurred.'));
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, OtpEntity>> sentOtp(String cardOtpAction) async {
    if (await networkInfo.isConnected) {
      final remoteData = await remoteDataSource.sendOtp(cardOtpAction);
      try {
        return Right(remoteData);
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, String>> verifyOtpWallet(String otpRequestId, String otp) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.verifyOtpWallet(otpRequestId,otp);
        return Right(remoteData);
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, String>> payMerchant(TransferEntity entity) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.payMerchant(entity);
        return Right(remoteData);
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, String>> serverStatus() async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.serverStatus();
        if(remoteData == 'Success'){
          return const Right("Success");
        }else{
          return const Left(ServerFailure());
        }
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

}