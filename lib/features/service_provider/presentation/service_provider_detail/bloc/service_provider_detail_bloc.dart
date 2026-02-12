import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/service_provider_enitity.dart';

part 'service_provider_detail_event.dart';
part 'service_provider_detail_state.dart';

class ServiceProviderDetailBloc
    extends Bloc<ServiceProviderDetailEvent, ServiceProviderDetailState> {
  ServiceProviderDetailBloc() : super(const ServiceProviderDetailState()) {
    on<FetchUserDataEvent>(_onFetchUserDataEvent);
  }

  void _onFetchUserDataEvent(
    FetchUserDataEvent event,
    Emitter<ServiceProviderDetailState> emit,
  ) async{
    emit(state.copyWith(isLoading: true,spData: event.spList));
    await Future.delayed(const Duration(microseconds: 100));
    emit(state.copyWith(isLoading: false));
  }
}
