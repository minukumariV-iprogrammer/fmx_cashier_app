import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../../data/models/my_role_request_model.dart';
import '../../data/models/sp_list_model.dart';
import '../../data/models/work_area_response_model.dart';

abstract class ServiceProviderRepository {
  Future<Either<Failure,ServiceProviderListData>> getServiceProviderList(String userId,String fromWho,num pageNumber,String categoryId,String? searchValue);
  Future<Either<Failure,String>> createServiceProviderList(String id,MyRoleRequestModel request);
  Future<Either<Failure,List<CitiesAddress>>> workAreaResponse();
}