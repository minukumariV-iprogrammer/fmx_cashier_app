part of 'product_categories_cubit.dart';

@immutable
sealed class ProductCategoriesState {}

final class ProductInitial extends ProductCategoriesState {}

class ProductCategoriesLoading extends ProductCategoriesState {}

class ProductCategoriesLoaded extends ProductCategoriesState {
  final List<ServiceCategory> productCategories;

  ProductCategoriesLoaded({
    required this.productCategories,
  });

  ProductCategoriesLoaded copyWith({
    List<ServiceCategory>? productCategories,
  }) => ProductCategoriesLoaded(
      productCategories: productCategories ?? this.productCategories,
    );

  List<Object> get props => [productCategories];
}
class ProductDetailsError extends ProductCategoriesState {
  final String message;

  ProductDetailsError(this.message);

  @override
  List<Object> get props => [message];
}
