import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repositories/service_provider_repository.dart';
import '../datasoure/service_provider_data_source.dart';
import '../models/my_role_request_model.dart';
import '../models/sp_list_model.dart';
import '../models/work_area_response_model.dart';

class ServiceProviderRepositoryImpl implements ServiceProviderRepository {
  final ServiceProviderDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ServiceProviderRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });


  @override
  Future<Either<Failure, ServiceProviderListData>>
  getServiceProviderList(String userId,String fromWho,num pageNumber,String categoryId,String? searchValue) async {
    if (await networkInfo.isConnected) {
      try {
        final serviceProvider = await remoteDataSource.serviceProviderList(userId,fromWho,pageNumber,categoryId,searchValue);
        return Right(serviceProvider);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } on NetworkException catch (_) {
        return const Left(NetworkFailure());
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: 'No Internet connection.'));
    }
  }

  @override
  Future<Either<Failure,String>> createServiceProviderList(String id,MyRoleRequestModel request) async{
    if (await networkInfo.isConnected) {
      try {
        final createServiceProvider = await remoteDataSource.createServiceProvider(id,request);
        return Right(createServiceProvider);
      } on ServerException  {
        return const Left(ServerFailure());
      } on NetworkException catch (_) {
        return const Left(NetworkFailure());
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: 'No Internet connection.'));
    }
  }

  @override
  Future<Either<Failure,List<CitiesAddress>>> workAreaResponse() async{
    if (await networkInfo.isConnected) {
      try {
        final workArea = await remoteDataSource.workArea();
        return Right(workArea);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } on NetworkException catch (_) {
        return const Left(NetworkFailure());
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: 'No Internet connection.'));
    }
  }
}
