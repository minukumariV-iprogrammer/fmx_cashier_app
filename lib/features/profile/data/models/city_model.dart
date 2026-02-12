import '../../domain/entities/city_entity.dart';

class CityModel extends CityEntity {
  const CityModel({required super.id, required super.cityName, required super.stateId, required super.stateName});

  factory CityModel.fromJson(Map<String, dynamic> json) => CityModel(
      id: json['id'] as String,
      cityName: json['cityName'] as String,
      stateId: json['stateId'] as String,
      stateName: json['stateName'] as String,
    );

  Map<String, dynamic> toJson() => {
      'id': id,
      'cityName': cityName,
      'stateId': stateId,
      'stateName': stateName,
    };
}