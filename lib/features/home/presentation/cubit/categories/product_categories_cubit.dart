import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_product_category.dart';
import '../../../domain/entities/service_category.dart';

part 'product_categories_state.dart';

class ProductCategoriesCubit extends Cubit<ProductCategoriesState> {
  final GetProductCategory getProductCategory;
  ProductCategoriesCubit({required this.getProductCategory}) : super(ProductInitial());

  Future<void> fetchProductCategories() async {
    emit(ProductCategoriesLoading());
    final failureOrCategories = await getProductCategory();
    failureOrCategories.fold(
          (failure) => emit(ProductDetailsError(failure.message)),
          (categories) => emit(ProductCategoriesLoaded(productCategories: categories)),
    );
  }
}
