part of 'service_provider_detail_bloc.dart';

abstract class ServiceProviderDetailEvent extends Equatable {}

class FetchUserDataEvent extends ServiceProviderDetailEvent {
  final SpList? spList;

  FetchUserDataEvent({this.spList});
  @override
  List<Object?> get props => [spList];
}
