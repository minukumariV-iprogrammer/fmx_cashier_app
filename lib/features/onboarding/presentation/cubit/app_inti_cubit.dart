import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../domain/entities/app_init_entity.dart';
import '../../domain/entities/tnc_entity.dart';
import '../../domain/usecase/get_app_init.dart';
import '../../domain/usecase/get_tnc.dart';

part 'app_inti_state.dart';

class AppIntiCubit extends Cubit<AppIntiState> {
  final GetTnc getTnc;
  final GetAppInit getAppInit;
  AppIntiCubit({required this.getTnc,required this.getAppInit}) : super(AppIntiInitial());
  Future<void> getAppInitData() async {
    emit(AppIntiLoading());
    try{
      final result = await getAppInit();
      result.fold((failure) {
        emit(AppIntiFailure());
      }, (success) {
        sl<SaveSecureDataUseCase>()(key: SharedPreferenceKeys.termsAndConditionsUrl,value: success.termAndConditionsUrl);
        emit(AppIntiSuccess(success));
      },);
    }catch(e){
      emit(AppIntiFailure());
    }
  }


  Future<void> getTermsAndConditions(String type) async {
    emit(TermAndConditionsLoading());
    try{
      final result = await getTnc();
      result.fold((failure) {
        emit(TermAndConditionsFailure());
      }, (success) {
        final tnc = success.firstWhere((element) => element.type == type);
        emit(TermAndConditionsSuccess(tnc));
      },);
    }catch(e){
      emit(TermAndConditionsFailure());
    }
  }
}
