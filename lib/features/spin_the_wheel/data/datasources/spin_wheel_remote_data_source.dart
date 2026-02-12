import 'dart:math';

import '../../../../core/network/api_service.dart';
import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/handle_api_call.dart';
import '../models/clame_points_request_model.dart';
import '../models/spin_the_wheel_model.dart';


abstract class SpinWheelRemoteDataSource {
  Future<SpinTheWheelModel> getWheelItems(String spinId);
  Future<String> claimPrize(String spinId,String userId,num claimPrize);
}

class SpinWheelRemoteDataSourceImpl implements SpinWheelRemoteDataSource {
  final ApiService apiService;
  SpinWheelRemoteDataSourceImpl({required this.apiService});

  @override
  Future<SpinTheWheelModel> getWheelItems(String spinId) async {

    final response = await handleApiCall(apiService.getSpinTheWheel(spinId));

    if (response.success == true && response.data != null) {
      final firstQuestion = (response.data!.questions?.isNotEmpty ?? false)
          ? response.data!.questions![0]
          : null;

      var calculatedStatus = "Inactive";
      if(response.data!.status == "live"){
        final totalBudget = response.data?.totalBudget ?? 0.0;
        final usedBudget = response.data?.usedBudget ?? 0.0;
        final remainingBudget = totalBudget - usedBudget;
        final wheelItems = response.data?.wheelItems ?? [];
        if (wheelItems.isNotEmpty) {

          final maxItemValue = wheelItems
              .map((item) => item.value ?? 0.0)
              .reduce(max);

          if (remainingBudget >= maxItemValue) {
            calculatedStatus = "live";
          }
        }
      }



      final spinTheWheelModel = SpinTheWheelModel(
        wheelItems: response.data!.wheelItems ?? [],
        questionText: firstQuestion?.questionText ?? "",
        questionOptions: firstQuestion?.options ?? [""],
        correctOption: firstQuestion?.correctAnswer ?? "",
        correctAnswerInfo: firstQuestion?.hint ?? "No hint available.",
        status: calculatedStatus,
      );
      return spinTheWheelModel;
    } else {
      throw ServerException(message: '');
    }
  }

  @override
  Future<String> claimPrize(String spinId, String userId, num claimPrize) async{
    final response = await handleApiCall(apiService.claimPrize(
        ClamePointsRequestModel(
            spinConfigurationId: spinId,
            userId: userId,
            claimedPoints: claimPrize)));
    if (response.success == true) {
      if(response.message == "Better luck next time"){
        throw ServerException(message: '');
      }else{
        return "Success";
      }
    } else {
      throw ServerException(message: '');
    }
  }
}