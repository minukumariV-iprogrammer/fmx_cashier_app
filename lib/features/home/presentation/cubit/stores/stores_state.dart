part of 'stores_cubit.dart';

abstract class StoresState extends Equatable {
  const StoresState();

  @override
  List<Object> get props => [];
}

class StoresInitial extends StoresState {}

class StoresLoadingState extends StoresState {} // For the initial full-screen load

class StoresSuccessState extends StoresState {
  final List<FaydaStoreEntity> faydaStores;
  final num totalRecord;
  final bool hasReachedMax;

  const StoresSuccessState({
    this.faydaStores = const [],
    this.hasReachedMax = false,
    this.totalRecord = 0,
  });

  StoresSuccessState copyWith({
    List<FaydaStoreEntity>? faydaStores,
    bool? hasReachedMax,
    num? totalRecord
  }) => StoresSuccessState(
      faydaStores: faydaStores ?? this.faydaStores,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      totalRecord: totalRecord ?? this.totalRecord
    );

  @override
  List<Object> get props => [faydaStores, hasReachedMax,totalRecord];
}

class StoresErrorState extends StoresState {
  final String message;
  const StoresErrorState(this.message);

  @override
  List<Object> get props => [message];
}
