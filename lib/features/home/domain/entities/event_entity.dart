import 'package:equatable/equatable.dart';


class EventEntity extends Equatable {
  final int id;
  final String title;
  final String description;
  final String endDate;
  final int numberOfWinners;
  final String prize;
  final int eligibleCoupons;
  final List<String> imageUrls;

  const EventEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.endDate,
    required this.numberOfWinners,
    required this.prize,
    required this.eligibleCoupons,
    required this.imageUrls,
  });

  @override
  List<Object?> get props => [id, title, description,endDate,numberOfWinners,prize,eligibleCoupons,imageUrls];
}
