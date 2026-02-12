part of 'help_support_bloc.dart';

abstract class HelpSupportEvent extends Equatable {
  const HelpSupportEvent();

  @override
  List<Object> get props => [];
}

class LoadHelpSupportContent extends HelpSupportEvent {}

// Event for tapping the phone number
class CallSupportTapped extends HelpSupportEvent {
  final String phoneNumber;
  const CallSupportTapped({required this.phoneNumber});
  @override
  List<Object> get props => [phoneNumber];
}

// Event for tapping the email
class EmailSupportTapped extends HelpSupportEvent {
  final String emailAddress;
  const EmailSupportTapped({required this.emailAddress});
  @override
  List<Object> get props => [emailAddress];
}

// Event for tapping the website
class WebsiteTapped extends HelpSupportEvent {
  final String url;
  const WebsiteTapped({required this.url});
  @override
  List<Object> get props => [url];
}

class GetFaqsEvent extends HelpSupportEvent {}