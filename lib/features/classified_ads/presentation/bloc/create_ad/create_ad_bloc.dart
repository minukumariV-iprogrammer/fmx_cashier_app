import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/shared_preference_keys.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../../core/utils/ui_utils.dart';
import '../../../domain/entities/classified_ad.dart';
import '../../../domain/usecase/create_classified_ad.dart';

part 'create_ad_event.dart';
part 'create_ad_state.dart';

class CreateAdBloc extends Bloc<CreateAdEvent, CreateAdState> {
  final CreateClassifiedAd _createClassifiedAd;
  CreateAdBloc({required CreateClassifiedAd createClassifiedAd})
      : _createClassifiedAd = createClassifiedAd, super(const CreateAdState()) {
    on<TitleChanged>(_onTitleChanged);
    on<CompanyChanged>(_onCompanyChanged);
    on<ExperienceChanged>(_onExperienceChanged);
    on<JobTypeChanged>(_onJobTypeChanged);
    on<MonthlyIncomeChanged>(_onMonthlyIncomeChanged);
    on<AboutChanged>(_onAboutChanged);
    on<StateChanged>(_onStateChanged);
    on<ZipCodeChanged>(_onZipCodeChanged);
    on<CityChanged>(_onCityChanged);
    on<AddressChanged>(_onAddressChanged);
    on<MobileNumberChanged>(_onMobileNumberChanged);
    on<AlternateMobileChanged>(_onAlternateMobileChanged);
    on<WhatsappNumberChanged>(_onWhatsappNumberChanged);
    on<EmailChanged>(_onEmailChanged);
    on<StartDateChanged>(_onStartDateChanged);
    on<EndDateChanged>(_onEndDateChanged);
    on<FormSubmitted>(_onFormSubmitted);
    on<LoadPreData>(_onLoadPreData);
    on<ClassifiedProfileImage>(_onProfileNameChange);
    on<ResetForm>(_onResetForm);
  }

  Future<void> _onLoadPreData(LoadPreData event, Emitter<CreateAdState> emit) async {
    final readData = sl<ReadSecureDataUseCase>();
    final userCity = await readData(key: SharedPreferenceKeys.userCityName);
    final userState = await readData(key: SharedPreferenceKeys.userStateName);
    final mobileNumber = await readData(key: SharedPreferenceKeys.userPhone);
    // emit(state.copyWith(city: userCity, state: userState, mobileNumber: mobileNumber));
    emit(state.copyWith(
      city: userCity?.capitalize(),
      state: userState?.capitalize(),
      mobileNumber: mobileNumber,
    ));
  }


  // Central validation logic
  CreateAdState _validate(CreateAdState state) {
    String? emailError;
    String? mobileNumberError;
    String? zipCodeError;
    String? startDateError;
    String? endDateError;
    String? experienceError;

    // Email Validation
    if (state.email.isNotEmpty && !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(state.email)) {
      emailError = 'Enter a valid email address.';
    }

    // Mobile Number Validation

    if(state.alternateMobile != null && state.alternateMobile!.isNotEmpty){
      if(state.mobileNumber == state.alternateMobile){
        mobileNumberError = 'Mobile number and alternate mobile number cannot be same';
      }
    }
    // Zip Code Validation
    if (state.zipCode.isNotEmpty && !RegExp(r'^\d{1,6}$').hasMatch(state.zipCode)) {
      zipCodeError = 'Must be up to 6 digits.';
    }
    // Experence Validation
    if (state.experience.isNegative || state.experience > 50) {
      experienceError = 'Enter a valid experience.';
    }

    // Date Validation
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);

    if (state.startDate != null && state.startDate!.isBefore(tomorrow)) {
      startDateError = 'Start date must be tomorrow or later.';
    }

    if (state.startDate != null && state.endDate != null && !state.endDate!.isAfter(state.startDate!)) {
      endDateError = 'End date must be after the start date.';
    }

    return state.copyWith(
      emailError: emailError,
      mobileNumberError: mobileNumberError,
      zipCodeError: zipCodeError,
      startDateError: startDateError,
      endDateError: endDateError,
      experienceError: experienceError,
    );
  }

  // Each event handler updates its value and then triggers validation
  void _onTitleChanged(TitleChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(title: event.title)));
  void _onCompanyChanged(CompanyChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(company: event.company)));
  void _onExperienceChanged(ExperienceChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(experience: num.parse(event.experience))));
  void _onJobTypeChanged(JobTypeChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(jobType: event.jobType)));
  void _onMonthlyIncomeChanged(MonthlyIncomeChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(monthlyIncome: event.monthlyIncome)));
  void _onAboutChanged(AboutChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(about: event.about)));
  void _onStateChanged(StateChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(state: event.state)));
  void _onZipCodeChanged(ZipCodeChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(zipCode: event.zipCode)));
  void _onCityChanged(CityChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(city: event.city)));
  void _onAddressChanged(AddressChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(address: event.address)));
  void _onMobileNumberChanged(MobileNumberChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(mobileNumber: event.mobileNumber)));
  void _onAlternateMobileChanged(AlternateMobileChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(alternateMobile: event.alternateMobile)));
  void _onWhatsappNumberChanged(WhatsappNumberChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(whatsappNumber: event.whatsappNumber)));
  void _onEmailChanged(EmailChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(email: event.email)));
  void _onStartDateChanged(StartDateChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(startDate: event.startDate)));
  void _onEndDateChanged(EndDateChanged event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(endDate: event.endDate)));
  void _onProfileNameChange(ClassifiedProfileImage event, Emitter<CreateAdState> emit) => emit(_validate(state.copyWith(profileImage: event.profileImage)));

  Future<void> _onFormSubmitted(FormSubmitted event, Emitter<CreateAdState> emit) async {
    final validatedState = _validate(state);
    emit(validatedState);

    if (!validatedState.isFormValid) {
      emit(state.copyWith(status: FormStatus.invalid));
      await Future.delayed(const Duration(milliseconds: 100));
      emit(state.copyWith(status: FormStatus.initial));
      return;
    }

    emit(state.copyWith(status: FormStatus.loading));
    try {
      final ad = ClassifiedAd(
        title: state.title,
        company: state.company,
        jobType: state.jobType!,
        state: state.state!,
        zipCode: state.zipCode,
        mobileNumber: state.mobileNumber,
        email: state.email,
        adIcon: state.profileImage ?? "",
        startDate: state.startDate!,
        endDate: state.endDate!,
        experience: (state.experience != 0) ? state.experience : null,
        monthlyIncome: (state.monthlyIncome != 0) ? state.monthlyIncome : null,
        about: state.about.isNotEmpty ? state.about : null,
        city: state.city.isNotEmpty ? state.city : null,
        address: state.address.isNotEmpty ? state.address : null,
        alternateMobile: state.alternateMobile.isNotEmpty ? state.alternateMobile : null,
        whatsappNumber: state.whatsappNumber.isNotEmpty ? state.whatsappNumber : null,
      );

      final result = await _createClassifiedAd(ad);
      result.fold(
            (failure) {
          emit(state.copyWith(status: FormStatus.failure));
        },
            (classifiedAd) {
          emit(state.copyWith(status: FormStatus.success, jobId: classifiedAd.uniqueId));
        },
      );
      emit(state.copyWith(status: FormStatus.success));
    } catch (e) {
      emit(state.copyWith(status: FormStatus.failure));
    }
  }

  FutureOr<void> _onResetForm(ResetForm event, Emitter<CreateAdState> emit) {
    emit(state.copyWith(status: FormStatus.initial));
  }
}