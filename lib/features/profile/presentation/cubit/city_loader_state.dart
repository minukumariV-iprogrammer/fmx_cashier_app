part of 'city_loader_cubit.dart';

abstract class CityLoaderState extends Equatable {
  const CityLoaderState();
  @override
  List<Object?> get props => [];
}

class CityLoaderInitial extends CityLoaderState {}
class CityLoaderLoading extends CityLoaderState {}

class CityLoaderSuccess extends CityLoaderState {
  final List<CityEntity> cities;
  // + Add a property to hold the preselected city entity
  final CityEntity? preselectedCity;

  // + Update the constructor
  const CityLoaderSuccess({required this.cities, this.preselectedCity});

  // + Update props for Equatable
  @override
  List<Object?> get props => [cities, preselectedCity];
}

class CityLoaderError extends CityLoaderState {
  final String message;
  const CityLoaderError(this.message);
  @override
  List<Object?> get props => [message];
}