part of 'language_bloc.dart';

abstract class LanguageEvent extends Equatable {
  const LanguageEvent();

  @override
  List<Object> get props => [];
}

class SelectLanguage extends LanguageEvent {
  final String languageCode; // e.g., "en", "hi"

  const SelectLanguage(this.languageCode);

  @override
  List<Object> get props => [languageCode];
}

class LoadSavedLanguage extends LanguageEvent {} // To load previously saved language