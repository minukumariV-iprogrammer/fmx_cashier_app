part of 'location_selection_bloc.dart'; // Link to the BLoC file

abstract class LocationSelectionState extends Equatable {
  final CityEntity? selectedCity; // Use CityEntity
  const LocationSelectionState({this.selectedCity});
  @override
  List<Object?> get props => [selectedCity];
}

class LocationSelectionInitial extends LocationSelectionState {}

class LocationSelectionReady extends LocationSelectionState {
  const LocationSelectionReady({super.selectedCity});
}

class LocationSelectionSaving extends LocationSelectionState {
  const LocationSelectionSaving({required CityEntity super.selectedCity});
}

class LocationSelectionSaveSuccess extends LocationSelectionState {
  const LocationSelectionSaveSuccess({required CityEntity super.selectedCity});
}

class LocationSelectionSaveFailure extends LocationSelectionState {
  final String errorMessage;
  const LocationSelectionSaveFailure({
    required super.selectedCity,
    required this.errorMessage,
  });
  @override
  List<Object?> get props => [super.selectedCity, errorMessage];
}