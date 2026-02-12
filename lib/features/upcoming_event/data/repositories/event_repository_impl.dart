import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/event_entity.dart';
import '../../domain/entities/winner_entity.dart';
import '../../domain/repositories/event_repository.dart';
import '../datasource/event_remote_data_source.dart';

class EventRepositoryImpl implements EventRepository {
  final NetworkInfo networkInfo;
  final EventRemoteDataSource remoteDataSource;

  EventRepositoryImpl(this.remoteDataSource, this.networkInfo);

  @override
  Future<Either<Failure, List<EventEntity>>> getEvents({required String eventType, required int page,}) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.getEvents(eventType: eventType, page: page);
        return Right(remoteData);
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, List<WinnerEntity>>> getWinner({required String eventId, required int page}) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.getWinners(eventId: eventId, page: page);
        return Right(remoteData);
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      }catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }
}