import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/winner_entity.dart';
import '../repositories/event_repository.dart';

class GetWinners implements UseCase<List<WinnerEntity>,GetWinnerParams> {
  final EventRepository repository;

  GetWinners(this.repository);

  @override
  Future<Either<Failure, List<WinnerEntity>>> call(GetWinnerParams params) async => await repository.getWinner(
    eventId: params.eventId,
    page: params.page
  );
}

class GetWinnerParams {
  final String eventId;
  final int page;

  GetWinnerParams({required this.eventId, required this.page});
}