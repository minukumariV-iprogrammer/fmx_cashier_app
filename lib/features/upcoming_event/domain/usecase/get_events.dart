import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/event_entity.dart';
import '../repositories/event_repository.dart';

class GetEvents implements UseCase<List<EventEntity>, GetEventsParams> {
  final EventRepository repository;

  GetEvents(this.repository);

  @override
  Future<Either<Failure, List<EventEntity>>> call(GetEventsParams params) async => await repository.getEvents(
      eventType: params.eventType,
      page: params.page,
    );
}

class GetEventsParams {
  final String eventType;
  final int page;

  GetEventsParams({required this.eventType, required this.page});
}