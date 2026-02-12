import 'package:dartz/dartz.dart';

import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/prize_entity.dart';
import '../entities/question_entity.dart';
import '../repositories/spin_wheel_repository.dart';

class SubmitAnswerParams {
  final QuestionEntity question;
  final String selectedOptionId;
  final String coinsValue;
  SubmitAnswerParams({required this.question, required this.selectedOptionId,required this.coinsValue});
}

class SubmitAnswerAndGetPrize implements UseCase<PrizeEntity, SubmitAnswerParams> {
  final SpinWheelRepository spinWheelRepository;
  SubmitAnswerAndGetPrize(this.spinWheelRepository);

  @override
  Future<Either<Failure, PrizeEntity>> call(SubmitAnswerParams params) async {
    final isCorrect = params.selectedOptionId == params.question.correctOption;
    PrizeEntity prize;

    if (isCorrect) {
      prize = PrizeEntity(
        value: num.parse(params.coinsValue),
        status: PrizeStatus.won,
      );
      final result = await spinWheelRepository.claimPrize(prize);
      return result.fold(
            (failure) => Left(failure),
            (_) => Right(prize),
      );
    } else {
      prize = const PrizeEntity(
        value: 0,
        status: PrizeStatus.lost,
      );
      return Right(prize);
    }
  }
}