import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../service_provider/data/models/sp_category_model.dart';
import '../../../domain/usecases/get_service_category.dart';

part 'service_categories_state.dart';

class ServiceCategoriesCubit extends Cubit<ServiceCategoriesState> {
  final GetServiceCategory getServiceCategory;
  ServiceCategoriesCubit({required this.getServiceCategory}) : super(ServiceCategoriesInitial());

  Future<void> fetchCategories() async {
    emit(ServiceProviderCategoriesLoading());
    final failureOrCategories = await getServiceCategory();
    failureOrCategories.fold(
          (failure) => emit(ServiceCategoriesDetailsError(failure.message)),
          (categories) => emit(ServiceProviderCategoriesLoaded(spCategoryModel: categories)),
    );
  }
}
