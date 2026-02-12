import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../entities/event_entity.dart';
import '../entities/winner_entity.dart';

abstract class EventRepository {
  Future<Either<Failure, List<EventEntity>>> getEvents({
    required String eventType, // 'past' or 'upcoming'
    required int page,
  });

  Future<Either<Failure, List<WinnerEntity>>> getWinner({
    required String eventId,
    required int page,
  });
}