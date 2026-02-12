part of 'service_provider_bloc.dart';

abstract class ServiceProviderEvent extends Equatable{}

class FetchServiceProviderList extends ServiceProviderEvent{
  final String fromWho;
  final String? categoryId;
  final String? searchValue;
  FetchServiceProviderList(this.fromWho,{this.categoryId,this.searchValue});
  @override
  List<Object?> get props => [fromWho,categoryId,searchValue];
}

class FetchMoreServiceProviderList extends ServiceProviderEvent{
  final String fromWho;
  final String? categoryId;
  final String? searchValue;
  FetchMoreServiceProviderList(this.fromWho,{this.categoryId,this.searchValue});
  @override
  List<Object?> get props => [fromWho,categoryId,searchValue];
}
