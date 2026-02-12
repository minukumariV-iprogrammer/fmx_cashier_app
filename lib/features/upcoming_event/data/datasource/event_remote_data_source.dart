import '../../../../core/network/api_service.dart';
import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/utils/date_utils.dart';
import '../../domain/entities/winner_entity.dart';
import '../model/event_model.dart';
import '../model/get_events_request_model.dart';
import '../model/get_winner_list_request_model.dart';


abstract class EventRemoteDataSource {
  Future<List<EventModel>> getEvents({required String eventType, required int page,});
  Future<List<WinnerEntity>> getWinners({required String eventId, required int page,});
}

class EventRemoteDataSourceImpl implements EventRemoteDataSource {
  final ApiService _apiService;

  EventRemoteDataSourceImpl(this._apiService);

  @override
  Future<List<EventModel>> getEvents({required String eventType, required int page}) async {

    final requestModel = GetEventsRequestModel(
      page: page,
      limit: eventType == 'past'?24:10,
      status: eventType == 'past' ? 'completed' : 'upcoming',
    );

    final response = await _apiService.getUpcomingEvents(requestModel);
    if (response.success == true) {
      final events = <EventModel>[];
      final total = response.data?.total ?? 0;
      response.data?.list?.forEach((element) {
        events.add(EventModel(
          id: element.id.toString(),
          title: element.name.toString(),
          description: element.marketingMessage.toString() == '' ? 'To win, shop from Fayda Stores before' : element.marketingMessage.toString(),
          eventDate: LocalDateUtils.convertUtcToLocal(DateTime.parse(element.executionDatetime ?? element.startDatetime.toString())),
          startDatetime: LocalDateUtils.convertUtcToLocal(DateTime.parse(element.startDatetime.toString())),
          endDatetime: LocalDateUtils.convertUtcToLocal(DateTime.parse(element.endDatetime.toString())),
          imageBanners: element.images ?? [],
          isWinner: element.spinEventId == null ? eventType == 'past' ? true : false : false,
          prize: element.spinEventId == null 
            ? (element.prizeConfig!.length > 1 
                ? "${element.prizeConfig![0].giftDescription ?? ""} & Many more" 
                : element.prizeConfig![0].giftDescription ?? "")
            : "",
          winnerCount: element.spinEventId == null ? (element.winnersCount ?? 0) : 0,
          eligibleCoupons: element.eligibleCouponCount ?? 0,
          total: total,
          type: element.type,
          status: element.status,
          isPlayed: element.isPlayed,
        ));
      });
      return events;
    }else{
      throw ServerException(message: "Something went wrong");
    }
  }

  @override
  Future<List<WinnerEntity>> getWinners({required String eventId, required int page}) async {
    final response = await _apiService.getWinnerList(GetWinnerListRequestModel(
      luckyDrawConfigId: eventId,
      page: page,
      limit: 10,
    ));

    if(response.success == true){
      final winners = <WinnerEntity>[];
      for (var element in response.data?.data ?? []) {
        winners.add(WinnerEntity(
            name: element.customerName ?? "--",
            shopName: element.storeName ?? "--",
            shopId: element.storeId ?? "",
            avatarUrl: element.customerImage ?? "",
            isClaimed: element.isRedeemed == 1 ? true : false,
            isMyCoupon: element.isMyCoupon ?? false,
            prize: element.prizeConfig?.giftDescription ?? "--",
            userId: element.customerId ?? ""));
      }
      return winners;
    }else{
      throw ServerException(message: "Something went wrong");
    }
  }
}