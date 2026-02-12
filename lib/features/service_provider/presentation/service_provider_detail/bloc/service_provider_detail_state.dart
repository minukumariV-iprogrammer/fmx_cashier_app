part of 'service_provider_detail_bloc.dart';
//
// abstract class ServiceProviderDetailState extends Equatable{}
//
//
// class ServiceProviderDetailInitialState extends ServiceProviderDetailState{
//   @override
//   List<Object?> get props => [];
// }
//
// class ServiceProviderDetailLoadingState extends ServiceProviderDetailState{
//   @override
//   List<Object?> get props => [];
// }
//
// class ServiceProviderDetailLoadedState extends ServiceProviderDetailState{
//   final SpList? spList;
//
//   ServiceProviderDetailLoadedState({this.spList});
//   @override
//   List<Object?> get props => [];
// }
//
// class ServiceProviderDetailFailureState extends ServiceProviderDetailState{
//   @override
//   List<Object?> get props => [];
//
// }

class ServiceProviderDetailState extends Equatable {
  final bool? isLoading;
  final SpList? spData;

  const ServiceProviderDetailState({this.isLoading = false, this.spData});

  ServiceProviderDetailState copyWith({bool? isLoading, SpList? spData}) => ServiceProviderDetailState(
      isLoading: isLoading,
      spData: spData ?? this.spData,
    );

  @override
  List<Object?> get props => [isLoading, spData];
}
