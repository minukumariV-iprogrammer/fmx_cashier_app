import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';

part 'language_event.dart';
part 'language_state.dart';

class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  // final SetLanguageUseCase? setLanguageUseCase; // Optional: Inject use case

  LanguageBloc(/*{this.setLanguageUseCase}*/) : super(LanguageInitial()) {
    on<SelectLanguage>(_onSelectLanguage);
    on<LoadSavedLanguage>(_onLoadSavedLanguage);
  }

  Future<void> _onSelectLanguage(
      SelectLanguage event, Emitter<LanguageState> emit) async {
    emit(LanguageLoading());
    try {
      final saveData = sl<SaveSecureDataUseCase>();
      await saveData(key: SharedPreferenceKeys.kSelectedLanguageKey, value: event.languageCode);
      emit(LanguageSelected(event.languageCode));
    } catch (e) {
      emit(LanguageError("Failed to set language: ${e.toString()}"));
    }
  }

  Future<void> _onLoadSavedLanguage(
      LoadSavedLanguage event, Emitter<LanguageState> emit) async {
    emit(LanguageLoading());
    try {
      final readData = sl<ReadSecureDataUseCase>();
      final savedLang = await readData(key: SharedPreferenceKeys.kSelectedLanguageKey);
      add(SelectLanguage(savedLang ?? 'en'));// For simplicity, starting with initial
    } catch (e) {
      emit(LanguageError("Failed to load saved language: ${e.toString()}"));
    }
  }
}