part of 'location_selection_bloc.dart'; // Link to the BLoC file

abstract class LocationSelectionEvent extends Equatable {
  const LocationSelectionEvent();
  @override
  List<Object?> get props => [];
}

class LocationSelectionDataInitialized extends LocationSelectionEvent {
  const LocationSelectionDataInitialized(); // Simplified
}

class LocationCityManuallySelected extends LocationSelectionEvent {
  final CityEntity selectedCity; // Use CityEntity
  const LocationCityManuallySelected(this.selectedCity);
  @override
  List<Object?> get props => [selectedCity];
}

class LocationSaveRequested extends LocationSelectionEvent {
  final Future<void> Function(CityEntity selectedCity) onSaveCallback;
  const LocationSaveRequested(this.onSaveCallback);
}