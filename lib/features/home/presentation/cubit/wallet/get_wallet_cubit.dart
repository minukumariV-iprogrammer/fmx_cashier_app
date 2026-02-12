import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/wallet_entity.dart';
import '../../../domain/usecases/get_wallet_details.dart';

part 'get_wallet_state.dart';

class GetWalletCubit extends Cubit<GetWalletState> {
 final GetWalletDetails getWalletDetails;
  GetWalletCubit({required this.getWalletDetails}) : super(GetWalletInitial());

  Future<void> getWallet() async {
    emit(GetWalletLoadingState());

    try {
      final result = await getWalletDetails();
      result.fold((failure) {
        emit(GetWalletErrorState());
      }, (success) {
        emit(GetWalletSuccessState(success));
      },);
    } catch (e) {
      emit(GetWalletErrorState());
    }
  }
}
