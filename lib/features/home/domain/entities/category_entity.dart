import 'package:equatable/equatable.dart';

class CategoryEntity extends Equatable {
  final int id;
  final String name;
  final String imageUrl;
  final String bgColorHex;

  const CategoryEntity({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.bgColorHex,
  });

  @override
  List<Object?> get props => [id, name, imageUrl, bgColorHex];
}
