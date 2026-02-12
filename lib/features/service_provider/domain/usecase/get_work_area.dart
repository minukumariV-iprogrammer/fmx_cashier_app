import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../../data/models/work_area_response_model.dart';
import '../repositories/service_provider_repository.dart';

class FetchWorkArea{
  final ServiceProviderRepository repository;

  FetchWorkArea(this.repository);

  Future<Either<Failure,List<CitiesAddress>>> call() async => await repository.workAreaResponse();
}