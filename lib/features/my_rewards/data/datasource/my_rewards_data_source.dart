import '../../../../core/network/api_service.dart';
import '../../../../core/network/handle_api_call.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../domain/entities/rewards_history_entity.dart';
import '../../domain/entities/rewards_history_item_entity.dart';
import '../models/rewards_history_response_model.dart';

abstract class MyRewardsDataSource {
  Future<RewardsHistoryEntity> getRewardsHistory({
    required int page,
    required int limit,
  });
}

class MyRewardsDataSourceImpl implements MyRewardsDataSource {
  final ApiService _apiService;

  MyRewardsDataSourceImpl(this._apiService);

  @override
  Future<RewardsHistoryEntity> getRewardsHistory({
    required int page,
    required int limit,
  }) async {
    try {
      final response = await handleApiCall(
        _apiService.getRewardListWithPagination(page: page, limit: limit),
      );
      
      if (response.success == true) {
        final responseModel = RewardsHistoryResponseModel.fromJson(response.toJson());
        return RewardsHistoryEntity(
          items: responseModel.data.items
              .map((item) => RewardsHistoryItemEntity(
                    id: item.id,
                    userId: item.userId,
                    coins: item.coins,
                    luckyCoupons: item.luckyCoupons,
                    transactionType: item.transactionType,
                    source: item.source,
                    referenceId: item.referenceId,
                    quantity: item.quantity,
                    totalAmount: item.totalAmount,
                    transferType: item.transferType,
                    invoiceNumber: item.invoiceNumber,
                    createdAt: LocalDateUtils.convertUtcToLocal(DateTime.parse(item.createdAt ?? DateTime.now().toString())).toString(),
                    sourceLabel: item.sourceLabel,
                    // storeLable: '${item.storeDetails?.storeName.capitalize() ?? ""}, ${item.storeDetails?.cityName.capitalize() ?? ""}, ${item.storeDetails?.stateName.capitalize() ?? ""}',
                    storeLable: [
                            item.storeDetails?.storeName,
                            item.storeDetails?.address?.replaceAll(',', ', '),
                            item.storeDetails?.cityName,
                            item.storeDetails?.stateName,
                          ]
                          .where(
                            (value) => value != null && value.trim().isNotEmpty,
                          )
                          .map((value) => value!.capitalize())
                          .join(', '),
                    ),
                  )
              .toList(),
          count: responseModel.data.count,
        );
      } else {
        throw Exception('Failed to fetch rewards history: ${response.message}');
      }
    } catch (e) {
      throw Exception('Failed to fetch rewards history: $e');
    }
  }
}
