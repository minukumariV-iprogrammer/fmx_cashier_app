import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/utils/color_utils.dart';
import '../../domain/entities/prize_entity.dart';
import '../../domain/entities/question_entity.dart';
import '../../domain/entities/spin_the_wheel_entity.dart';
import '../../domain/entities/wheel_item_entity.dart';
import '../../domain/repositories/spin_wheel_repository.dart';
import '../datasources/spin_wheel_remote_data_source.dart';

class SpinWheelRepositoryImpl implements SpinWheelRepository {
  final SpinWheelRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;


  SpinWheelRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, SpinTheWheelEntity>> getWheelItemsAndQuestion(String spinId) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.getWheelItems(spinId);
        final wheelItems = remoteData.wheelItems
            ?.map<WheelItemEntity>((item) => WheelItemEntity(
          value: item.value ?? 0,
          color: ColorUtils.getRandomAccentColor(),
          probability: 1,
        )).toList();
        final question = QuestionEntity(
          questionText: remoteData.questionText ?? "",
          questionOptions: remoteData.questionOptions ?? [],
          correctOption: remoteData.correctOption ?? "",
          correctAnswerInfo: remoteData.correctAnswerInfo ?? "",
        );
        return Right(SpinTheWheelEntity(
          items: wheelItems ?? [],
          question: question,
          status: remoteData.status ?? "",
        ));
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      } catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, String>> claimPrize(PrizeEntity prize) async {
    if (await networkInfo.isConnected) {
      try {
        final readData = sl<ReadSecureDataUseCase>();
        final userId = await readData(key: SharedPreferenceKeys.userId);
        final spinId = await readData(key: SharedPreferenceKeys.spinConfigId);
        final remoteData = await remoteDataSource.claimPrize(
          spinId ?? "",
          userId ?? "",
          prize.value,
        );
        return Right(remoteData);
      } on ServerException {
        return const Left(ServerFailure());
      } on NoDataException {
        return const Left(NoDataFailure());
      } catch(e){
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

}