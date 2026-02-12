part of 'service_provider_bloc.dart';

abstract class ServiceProviderState extends Equatable {
  const ServiceProviderState();

  @override
  List<Object> get props => [];
}

class ServiceProviderInitial extends ServiceProviderState {}

class ServiceProviderLoading extends ServiceProviderState {}
class ServiceProviderLoaded extends ServiceProviderState {
  final ServiceProviderListData serviceProviderListData;
  final bool hasReachedMax;
  final bool isLoadingMore;

  const ServiceProviderLoaded({
    required this.serviceProviderListData,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
  });

  ServiceProviderLoaded copyWith({
    ServiceProviderListData? serviceProviderListData,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) => ServiceProviderLoaded(
      serviceProviderListData: serviceProviderListData ?? this.serviceProviderListData,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );

  @override
  List<Object> get props => [serviceProviderListData, hasReachedMax, isLoadingMore];
}

class ServiceProviderError extends ServiceProviderState {
  final String message;
  const ServiceProviderError(this.message);
  @override
  List<Object> get props => [message];
}


class ServiceProviderDetailsLoaded extends ServiceProviderState {
  final SPCategoryModel spCategoryModel;
  const ServiceProviderDetailsLoaded(this.spCategoryModel);
  @override
  List<Object> get props => [spCategoryModel];
}

class ServiceProviderDetailsError extends ServiceProviderState {
  final String message;

  const ServiceProviderDetailsError(this.message);

  @override
  List<Object> get props => [message];
}
