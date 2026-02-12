import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/sp_category_model.dart';
import '../../../data/models/sp_list_model.dart';
import '../../../domain/usecase/get_service_provider.dart';

part 'service_provider_event.dart';
part 'service_provider_state.dart';

class ServiceProviderBloc
    extends Bloc<ServiceProviderEvent, ServiceProviderState> {
  final GetServiceProviderList getServiceProviderList;
  int _pageNumber = 1;
  static const int _pageSize = 10;

  ServiceProviderBloc({
    required this.getServiceProviderList,
  }) : super(ServiceProviderInitial()) {
    on<FetchServiceProviderList>(_onFetchServiceProviderList);
    on<FetchMoreServiceProviderList>(_onFetchMoreServiceProvider);
  }


  Future<void> _onFetchServiceProviderList(FetchServiceProviderList event, Emitter<ServiceProviderState> emit) async {
    emit(ServiceProviderLoading());
    try {
      final result = await getServiceProviderList(event.fromWho, _pageNumber,event.categoryId ?? "",event.searchValue);
      result.fold(
            (failure) => emit(ServiceProviderError(failure.message)),
            (serviceProviderListData) => emit(ServiceProviderLoaded(serviceProviderListData: serviceProviderListData, hasReachedMax: (serviceProviderListData.result?.length ?? 0) < _pageSize)),
      );
    } catch (e) {
      emit(ServiceProviderError(e.toString()));
    }
  }

  Future<void> _onFetchMoreServiceProvider(FetchMoreServiceProviderList event, Emitter<ServiceProviderState> emit) async {
    if (state is ServiceProviderLoaded) {
      final currentState = state as ServiceProviderLoaded;
      if (currentState.hasReachedMax || currentState.isLoadingMore) return;

      emit(currentState.copyWith(isLoadingMore: true));
      _pageNumber++;

      try {
        final result = await getServiceProviderList(event.fromWho, _pageNumber,event.categoryId ?? "",event.searchValue);
        result.fold(
              (failure) {
            _pageNumber--;
            emit(ServiceProviderError(failure.message));
          },
              (serviceProviderListData) {
                final temp = currentState.serviceProviderListData;
                temp.result?.addAll(serviceProviderListData.result ?? []);

            emit(currentState.copyWith(
              serviceProviderListData: temp,
              hasReachedMax: (serviceProviderListData.result?.length ?? 0) < _pageSize,
              isLoadingMore: false,
            ));
          },
        );
      } catch (e) {
        _pageNumber--; // Revert page number on error
        emit(ServiceProviderError(e.toString()));
      }
    }
  }
}

