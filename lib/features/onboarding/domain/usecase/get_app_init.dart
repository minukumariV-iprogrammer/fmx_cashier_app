import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/app_init_entity.dart';
import '../repositories/auth_repository.dart';

class GetAppInit {
  final AuthRepository repository;
  GetAppInit(this.repository);

  Future<Either<Failure, AppInitEntity>> call() async => await repository.getAppInit();
}