import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../core/usecase/usecase.dart';
import '../../../domain/entities/faq_entity.dart';
import '../../../domain/usecase/get_faqs.dart';

part 'help_support_event.dart';
part 'help_support_state.dart';

class HelpSupportBloc extends Bloc<HelpSupportEvent, HelpSupportState> {
  final GetFaqs _getFaqs;

  HelpSupportBloc({
    required GetFaqs getFaqs}) :  _getFaqs = getFaqs,super(HelpSupportInitial()) {
    on<LoadHelpSupportContent>(_onLoadContent);
    on<CallSupportTapped>(_onCallSupportTapped);
    on<EmailSupportTapped>(_onEmailSupportTapped);
    on<WebsiteTapped>(_onWebsiteTapped);
    on<GetFaqsEvent>(_onGetFaqsEvent);
  }


  void _onLoadContent(LoadHelpSupportContent event, Emitter<HelpSupportState> emit) {
    emit(HelpSupportLoadSuccess());
  }

  Future<void> _onCallSupportTapped(CallSupportTapped event, Emitter<HelpSupportState> emit) async {
    final url = Uri(scheme: 'tel', path: event.phoneNumber);
    await _launchUri(url, emit);
  }

  Future<void> _onEmailSupportTapped(EmailSupportTapped event, Emitter<HelpSupportState> emit) async {
    final url = Uri(scheme: 'mailto', path: event.emailAddress);
    await _launchUri(url, emit);
  }

  Future<void> _onWebsiteTapped(WebsiteTapped event, Emitter<HelpSupportState> emit) async {
    final url = Uri.parse(event.url);
    await _launchUri(url, emit, mode: LaunchMode.externalApplication);
  }

  Future<void> _launchUri(Uri url, Emitter<HelpSupportState> emit, {LaunchMode mode = LaunchMode.platformDefault}) async {
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: mode);
      } else {
        emit(HelpSupportActionFailure("Could not launch $url"));
      }
    } catch (e) {
      emit(HelpSupportActionFailure("An error occurred: $e"));
    }
  }

  Future<void> _onGetFaqsEvent(GetFaqsEvent event, Emitter<HelpSupportState> emit) async {
    emit(HelpSupportLoading());
    final failureOrFaqs = await _getFaqs(NoParams());
    emit(
      failureOrFaqs.fold(
            (failure) => HelpSupportError(),
            (faqs) => FaqLoaded(faqs: faqs),
      ),
    );
  }
}