import '../../domain/entities/event_entity.dart';

class EventModel extends EventEntity {
  const EventModel({
    required super.id,
    required super.title,
    required super.description,
    required super.eventDate,
    required super.startDatetime,
    required super.endDatetime,
    required super.prize,
    required super.winnerCount,
    required super.imageBanners,
    required super.type,
    super.isWinner,
    super.winnings,
    super.eligibleCoupons,
    super.total,
    super.status,
    super.isPlayed,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) => EventModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      eventDate: DateTime.parse(json['eventDate']),
    startDatetime: DateTime.parse(json['startDatetime']),
    endDatetime: DateTime.parse(json['endDatetime']),
      prize: json['prize'],
      winnerCount: json['winnerCount'],
      imageBanners: List<String>.from(json['imageBanners']),
      type: json['type'],
      isWinner: json['isWinner'],
      winnings: json['winnings'],
      eligibleCoupons: json['eligibleCoupons'],
      total: json['total'],
      status: json['status'],
      isPlayed: json['isPlayed'],
    );

  Map<String, dynamic> toJson() => {
      'id': id,
      'title': title,
      'description': description,
      'eventDate': eventDate.toIso8601String(),
    'startDatetime': startDatetime?.toIso8601String(),
    'endDatetime': endDatetime?.toIso8601String(),
      'prize': prize,
      'winnerCount': winnerCount,
      'imageBanners': imageBanners,
      'type':type,
      'isWinner': isWinner,
      'winnings': winnings,
      'eligibleCoupons': eligibleCoupons,
      'total': total,
      'status':status,
      'isPlayed': isPlayed,
    };
}