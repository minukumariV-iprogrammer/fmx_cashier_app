import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../domain/entities/city_entity.dart';
import '../../domain/usecase/get_cities.dart';

part 'city_loader_state.dart';

class CityLoaderCubit extends Cubit<CityLoaderState> {
  final GetCities getCitiesUseCase;

  CityLoaderCubit({required this.getCitiesUseCase})
      : super(CityLoaderInitial());

  Future<void> fetchCities() async {

    final readData = sl<ReadSecureDataUseCase>();
    final preselectedCityId = await readData(key: SharedPreferenceKeys.userCityId);
    emit(CityLoaderLoading());
    final failureOrCities = await getCitiesUseCase();
    failureOrCities.fold(
          (failure) {
        var errorMessage = 'Failed to load cities.';
        if (failure is ServerFailure) {
          errorMessage = failure.message;
        } else if (failure is NetworkFailure) {
          errorMessage = failure.message;
        }
        emit(CityLoaderError(errorMessage));
      },
          (cities) {
        CityEntity? preselectedCity;
        if (preselectedCityId != null) {
          try {
            preselectedCity =
                cities.firstWhere((city) => city.id == preselectedCityId);
          } catch (e) {
            // Handle case where ID is invalid or not found in the list
            preselectedCity = null;
          }
        }
        emit(
            CityLoaderSuccess(cities: cities, preselectedCity: preselectedCity));
      },
    );
  }
}