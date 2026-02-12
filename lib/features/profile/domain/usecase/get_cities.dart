import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/city_entity.dart';
import '../repositories/profile_repository.dart';

class GetCities {
  final ProfileRepository repository;

  GetCities(this.repository);

  Future<Either<Failure, List<CityEntity>>> call() async => await repository.getCities();
}