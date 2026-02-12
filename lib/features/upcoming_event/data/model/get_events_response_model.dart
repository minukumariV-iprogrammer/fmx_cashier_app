class GetEventsResponseModel {
  bool? success;
  String? message;
  EventsPayload? data;

  GetEventsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetEventsResponseModel.fromJson(Map<String, dynamic> json) => GetEventsResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? EventsPayload.fromJson(json['data'])
          : null,
    );
}

class EventsPayload {
  List<EventData>? list;
  int? page;
  int? limit;
  int? total;
  bool? claimGift;

  EventsPayload({
    this.list,
    this.page,
    this.limit,
    this.total,
    this.claimGift,
  });

  factory EventsPayload.fromJson(Map<String, dynamic> json) => EventsPayload(
      list: json['data'] != null
          ? List<EventData>.from(
        json['data'].map((x) => EventData.fromJson(x)),
      )
          : [],
      page: json['page'],
      limit: json['limit'],
      total: json['total'],
      claimGift: json['claimGift'],
    );
}

class EventData {
  String? id;
  String? type;
  String? name;
  String? startDatetime;
  String? endDatetime;
  String? executionDatetime;
  String? status;
  List<String>? images;
  String? marketingMessage;
  num? winnersCount;
  String? luckyDrawEventId;
  String? spinEventId;
  String? totalGiftAmount;
  String? totalGifts;
  String? giftValue;
  num? eligibleCouponCount;
  List<PrizeConfig>? prizeConfig;
  bool? isPlayed;


  EventData({
    this.id,
    this.type,
    this.name,
    this.startDatetime,
    this.endDatetime,
    this.executionDatetime,
    this.status,
    this.images,
    this.marketingMessage,
    this.winnersCount,
    this.luckyDrawEventId,
    this.spinEventId,
    this.totalGiftAmount,
    this.totalGifts,
    this.giftValue,
    this.eligibleCouponCount,
    this.prizeConfig,
    this.isPlayed
  });

  factory EventData.fromJson(Map<String, dynamic> json) => EventData(
      id: json['id'],
      type: json['type'],
      name: json['name'],
      startDatetime: json['startDatetime'],
      endDatetime: json['endDatetime'],
      executionDatetime: json['executionDatetime'],
      status: json['status'],
      isPlayed: json['isPlayed'],
      images: json['images'] != null
          ? List<String>.from(json['images'])
          : [],
      marketingMessage: json['marketingMessage'],
      winnersCount: json['winnersCount'],
      luckyDrawEventId: json['luckyDrawEventId'],
      spinEventId: json['spinEventId'],
      totalGiftAmount: json['totalGiftAmount']?.toString(),
      totalGifts: json['totalGifts']?.toString(),
      giftValue: json['giftValue']?.toString(),
      eligibleCouponCount: json['eligibleCouponCount'],
      prizeConfig: json['prizeConfig'] != null
          ? List<PrizeConfig>.from(
        json['prizeConfig'].map((x) => PrizeConfig.fromJson(x)),
      )
          : [],
    );
}


class PrizeConfig {
  num? position;
  num? noOfGifts;
  String? giftDescription;
  num? totalGiftAmount;

  PrizeConfig({
    this.position,
    this.noOfGifts,
    this.giftDescription,
    this.totalGiftAmount,
  });

  factory PrizeConfig.fromJson(Map<String, dynamic> json) => PrizeConfig(
      position: json['position'],
      noOfGifts: json['no_of_gifts'] ?? json['no_of_winners'],
      giftDescription: json['gift_description'],
      totalGiftAmount: json['total_gift_amount'],
    );
}