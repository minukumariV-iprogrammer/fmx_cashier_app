import 'package:equatable/equatable.dart';

class CityEntity extends Equatable {
  final String id;
  final String cityName;
  final String stateId;
  final String stateName;

  const CityEntity({required this.id, required this.cityName, required this.stateId, required this.stateName});

  @override
  List<Object?> get props => [id, cityName, stateId, stateName];
}