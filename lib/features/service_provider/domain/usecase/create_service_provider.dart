import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../../data/models/my_role_request_model.dart';
import '../repositories/service_provider_repository.dart' show ServiceProviderRepository;

class CreateServiceProvider {
  final ServiceProviderRepository repository;

  CreateServiceProvider(this.repository);

  Future<Either<Failure,String>> call(String id,MyRoleRequestModel request) async => await repository.createServiceProviderList(id,request);
}
