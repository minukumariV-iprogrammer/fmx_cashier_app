import 'package:equatable/equatable.dart';

import 'sub_category.dart';

class Category extends Equatable {
  final String icon;
  final String label;
  final List<SubCategory> subCategories;

  const Category({
    required this.icon,
    required this.label,
    required this.subCategories,
  });

  @override
  List<Object> get props => [label];
}