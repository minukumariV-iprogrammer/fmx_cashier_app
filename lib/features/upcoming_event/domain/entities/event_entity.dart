import 'package:equatable/equatable.dart';

class EventEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final DateTime eventDate;
  final DateTime? startDatetime;
  final DateTime? endDatetime;
  final String prize;
  final num winnerCount;
  final List<String> imageBanners;
  final bool? isWinner;
  final String? winnings; // e.g., "30 Fayda Coins"
  final num? eligibleCoupons;
  final num? total;
  final String? type;
  final String? status;
  final bool? isPlayed;

  const EventEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.eventDate,
    required this.startDatetime,
    required this.endDatetime,
    required this.prize,
    required this.winnerCount,
    required this.imageBanners,
    required this.status,
    this.isWinner,
    this.winnings,
    this.eligibleCoupons,
    this.total,
    this.type,
    this.isPlayed,
  });

  @override
  List<Object?> get props => [id, title, description, eventDate,startDatetime,endDatetime, prize, winnerCount, imageBanners, isWinner, winnings, eligibleCoupons, total,type,status,isPlayed];
}