import 'package:equatable/equatable.dart';

import 'category.dart';

class Store extends Equatable {
  final String name;
  final String storeId;
  final String merchantId;
  final List<Category> categories;

  const Store({required this.name, required this.storeId,required this.merchantId,required this.categories});

  @override
  List<Object> get props => [name,storeId,merchantId,categories];
}
