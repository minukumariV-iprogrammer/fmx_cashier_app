import '../../../../core/network/api_service.dart';
import '../../../../core/network/errors/exceptions.dart';
import '../../domain/entities/reward_entity.dart';
import '../model/get_reward_calculator_request_model.dart';

abstract class RewardCalculatorRemoteDataSource {
  Future<RewardEntity> getStoreReward(num storeSubcategoryMappingId,
      num mrp,
      String storeId);
}

class RewardCalculatorRemoteDataSourceImpl implements RewardCalculatorRemoteDataSource {
  final ApiService _apiService;
  RewardCalculatorRemoteDataSourceImpl(this._apiService);
  @override
  Future<RewardEntity> getStoreReward(num subCategoryId, num mrp, String storeId) async {

    final request = GetRewardCalculatorRequestModel(
      mrp: mrp,
      subCategoryId: subCategoryId,
      storeId: storeId,
    );
    final response = await _apiService.rewardCalculator(request);
    if(response.success == true){
      return RewardEntity(
        mrp: mrp,
        faydaCoins: (response.data?.giftVouchers ?? 0) * 20,
        faydaCoupons: response.data?.giftVouchers ?? 0
      );
    }else{
      throw ServerException(message: '');
    }
  }


}