part of 'app_inti_cubit.dart';

@immutable
sealed class AppIntiState {}

final class AppIntiInitial extends AppIntiState {}
final class AppIntiLoading extends AppIntiState {}
final class AppIntiSuccess extends AppIntiState {
  final AppInitEntity appInitEntity;
  AppIntiSuccess(this.appInitEntity);
}
final class AppIntiFailure extends AppIntiState {}

final class TermAndConditionsLoading extends AppIntiState {}
final class TermAndConditionsSuccess extends AppIntiState {
  final TncEntity tnc;
  TermAndConditionsSuccess(this.tnc);
}
final class TermAndConditionsFailure extends AppIntiState {}
