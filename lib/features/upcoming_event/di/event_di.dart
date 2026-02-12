import 'package:get_it/get_it.dart';

import '../data/datasource/event_remote_data_source.dart';
import '../data/repositories/event_repository_impl.dart';
import '../domain/repositories/event_repository.dart';
import '../domain/usecase/get_events.dart';
import '../domain/usecase/get_winners.dart';
import '../presentation/bloc/events/event_bloc.dart';
import '../presentation/bloc/winner/winner_bloc.dart';
import '../presentation/cubit/tab_event_cubit.dart';

void initEventDi(GetIt sl) {
  // Use Cases
  sl.registerLazySingleton(() => GetEvents(sl()));
  sl.registerLazySingleton(() => GetWinners(sl()));

  // BLoC
  sl.registerFactory(() => EventBloc(getEvents: sl()));
  sl.registerFactory(() => WinnerBloc(getWinner: sl()));
  sl.registerFactory(() => TabEventCubit());


  // Repository
  sl.registerLazySingleton<EventRepository>(() => EventRepositoryImpl(sl(), sl()));

  // Data Sources
  sl.registerLazySingleton<EventRemoteDataSource>(() => EventRemoteDataSourceImpl(sl()),);
}