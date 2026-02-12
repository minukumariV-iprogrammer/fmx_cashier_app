import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/tnc_entity.dart';
import '../repositories/auth_repository.dart';

class GetTnc {
  final AuthRepository repository;
  GetTnc(this.repository);

  Future<Either<Failure, List<TncEntity>>> call() async => await repository.getTermsAndConditions();
}