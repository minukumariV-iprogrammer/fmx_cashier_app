part of 'anousment_cubit.dart';

@immutable
sealed class AnousmentState {}

final class AnousmentInitial extends AnousmentState {}
final class AnnouncementLoadingState extends AnousmentState {}

final class AnnouncementLoadedState extends AnousmentState {
  final String announcement;
  AnnouncementLoadedState({required this.announcement});
  List<Object?> get props => [announcement];
}
final class AnnouncementError extends AnousmentState {}

