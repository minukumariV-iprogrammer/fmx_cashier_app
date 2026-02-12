part of 'help_support_bloc.dart';

abstract class HelpSupportState extends Equatable {
  const HelpSupportState();

  @override
  List<Object> get props => [];
}

class HelpSupportInitial extends HelpSupportState {}
class HelpSupportLoading extends HelpSupportState {}
class HelpSupportError extends HelpSupportState {}

class HelpSupportLoadSuccess extends HelpSupportState {}

// State to notify the UI of a failure to launch a URL
class HelpSupportActionFailure extends HelpSupportState {
  final String errorMessage;
  const HelpSupportActionFailure(this.errorMessage);

  @override
  List<Object> get props => [errorMessage];
}

class FaqLoaded extends HelpSupportState {
  final List<FaqEntity> faqs;

  const FaqLoaded({required this.faqs});

  @override
  List<Object> get props => [faqs];
}