import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/city_entity.dart';
import '../../../domain/usecase/save_city.dart'; // Use CityEntity

part 'location_selection_event.dart';
part 'location_selection_state.dart';

class LocationSelectionBloc extends Bloc<LocationSelectionEvent, LocationSelectionState> {
  final SaveCity saveCityUseCase;
  LocationSelectionBloc({required this.saveCityUseCase}) : super(LocationSelectionInitial()) {

    on<LocationSelectionDataInitialized>(_onDataInitialized);
    on<LocationCityManuallySelected>(_onCityManuallySelected);
    on<LocationSaveRequested>(_onSaveRequested);
  }

  void _onDataInitialized(LocationSelectionDataInitialized event, Emitter<LocationSelectionState> emit) {
    emit(const LocationSelectionReady());
  }

  void _onCityManuallySelected(LocationCityManuallySelected event, Emitter<LocationSelectionState> emit) {
    emit(LocationSelectionReady(selectedCity: event.selectedCity));
  }

  Future<void> _onSaveRequested(LocationSaveRequested event, Emitter<LocationSelectionState> emit) async {
    final currentSelectedCity = state.selectedCity;
    if (currentSelectedCity == null) {
      return;
    }
    emit(LocationSelectionSaving(selectedCity: currentSelectedCity));

    try{
      final result = await saveCityUseCase(currentSelectedCity);
      if (result.isRight()) {
        emit(LocationSelectionSaveSuccess(selectedCity: currentSelectedCity));
      }else{
        emit(LocationSelectionSaveFailure(selectedCity: currentSelectedCity, errorMessage: ""));
      }
    }catch(e){
      emit(LocationSelectionSaveFailure(selectedCity: currentSelectedCity, errorMessage: e.toString()));
    }
  }
}