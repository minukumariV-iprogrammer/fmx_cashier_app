import 'package:equatable/equatable.dart';


enum PrizeStatus { won, lost, pending }


class PrizeEntity extends Equatable {
  final num value;
  final PrizeStatus status;


  const PrizeEntity({
    required this.value,
    required this.status,
  });


  @override
  List<Object?> get props => [value, status];
}