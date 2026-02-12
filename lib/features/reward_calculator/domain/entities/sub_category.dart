import 'package:equatable/equatable.dart';

class SubCategory extends Equatable {
  final String name;
  final dynamic subCategoryId;

  const SubCategory({required this.name,required this.subCategoryId});

  @override
  List<Object> get props => [name,subCategoryId];
}