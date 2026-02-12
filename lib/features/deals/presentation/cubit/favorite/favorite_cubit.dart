import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/add_remove_favorite.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  final AddRemoveFavorite addRemoveFavorite;

  FavoriteCubit({ required this.addRemoveFavorite}) : super(FavoriteInitial());

  Future<void> setFavorite(String productId,bool isFavorite) async {
    emit(FavoriteLoadingState());
    try {
      final result = await addRemoveFavorite(productId,isFavorite);
      result.fold((failure) {
        emit(FavoriteErrorState());
      }, (success) {
        emit(FavoriteSuccessState(!isFavorite));
      },);
    } catch (e) {
      emit(FavoriteErrorState());
    }
  }
}
