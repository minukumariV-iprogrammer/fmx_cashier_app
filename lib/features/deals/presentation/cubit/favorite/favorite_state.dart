part of 'favorite_cubit.dart';

@immutable
sealed class FavoriteState {}

final class FavoriteInitial extends FavoriteState {}
class FavoriteLoadingState extends FavoriteState {}
class FavoriteSuccessState extends FavoriteState {
  final bool isFavorite;
  FavoriteSuccessState(this.isFavorite);
}
class FavoriteErrorState extends FavoriteState {}
