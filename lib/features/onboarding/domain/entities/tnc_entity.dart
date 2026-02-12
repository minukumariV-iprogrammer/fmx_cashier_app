import 'package:equatable/equatable.dart';

class TncEntity extends Equatable {
  final String type;
  final String description;

  const TncEntity({
    required this.type,
    required this.description,
  });

  @override
  List<Object?> get props => [
    type,
    description
  ];

  Map<String, dynamic> toJson() => {
    'type': type,
    'description': description,
  };

  factory TncEntity.fromJson(Map<String, dynamic> json) => TncEntity(
    type: json['type'],
    description: json['description'],
  );
}
