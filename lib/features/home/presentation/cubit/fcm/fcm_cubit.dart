import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/shared_preference_keys.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../../core/usecase/save_secure_data_usecase.dart';
import '../../../domain/usecases/save_new_fcm_token.dart';

part 'fcm_state.dart';
class FcmCubit extends Cubit<FcmState> {
  final SaveNewFcmToken _saveNewFcmTokenUseCase;
  StreamSubscription? _tokenSubscription;

  FcmCubit({
    required SaveNewFcmToken saveNewFcmTokenUseCase,
  })  :_saveNewFcmTokenUseCase = saveNewFcmTokenUseCase, super(FcmInitial());

  Future<void> listenForTokenChanges() async {
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
      sl<SaveSecureDataUseCase>()(key: SharedPreferenceKeys.fcmToken, value: newToken);
      await saveToken(newToken);
    }).onError((err) {});
  }

  Future<void> saveToken(String token) async {
    final result = await _saveNewFcmTokenUseCase();
    result.fold(
          (failure){},
          (r) {},
    );
  }

  @override
  Future<void> close() {
    _tokenSubscription?.cancel();
    return super.close();
  }
}