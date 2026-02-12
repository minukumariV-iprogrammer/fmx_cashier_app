part of 'service_categories_cubit.dart';

@immutable
sealed class ServiceCategoriesState {}

final class ServiceCategoriesInitial extends ServiceCategoriesState {}

class ServiceProviderCategoriesLoading extends ServiceCategoriesState {}

class ServiceProviderCategoriesLoaded extends ServiceCategoriesState {
  final List<SPCategoryModel> spCategoryModel;

  ServiceProviderCategoriesLoaded({
    required this.spCategoryModel,
  });

  ServiceProviderCategoriesLoaded copyWith({
    List<SPCategoryModel>? spCategoryModel,
  }) => ServiceProviderCategoriesLoaded(
      spCategoryModel: spCategoryModel ?? this.spCategoryModel,
    );

  List<Object> get props => [spCategoryModel];
}
class ServiceCategoriesDetailsError extends ServiceCategoriesState {
  final String message;

  ServiceCategoriesDetailsError(this.message);

  List<Object> get props => [message];
}
