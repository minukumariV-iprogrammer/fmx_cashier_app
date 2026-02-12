import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/faq_entity.dart';
import '../repositories/auth_repository.dart';

class GetFaqs extends UseCase<List<FaqEntity>, NoParams> {
  final AuthRepository repository;

  GetFaqs(this.repository);

  @override
  Future<Either<Failure, List<FaqEntity>>> call(NoParams params) async => await repository.getFaqs();
}