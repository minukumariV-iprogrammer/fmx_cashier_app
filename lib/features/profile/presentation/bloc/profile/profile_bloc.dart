import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../../core/constants/shared_preference_keys.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../../core/notification/notification_service.dart';
import '../../../../../core/usecase/delete_all_secure_data_usecase.dart';
import '../../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../../core/usecase/save_secure_data_usecase.dart';
import '../../../../../core/utils/date_utils.dart';
import '../../../domain/entities/save_profile_entity.dart';
import '../../../domain/entities/user_profile.dart';
import '../../../domain/usecase/delete_account_usecase.dart';
import '../../../domain/usecase/get_user_profile.dart';
import '../../../domain/usecase/logout_usecase.dart';
import '../../../domain/usecase/save_user_profile.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final SaveUserProfile _saveUserProfile;
  final GetUserProfile _getUserProfile;
  final LogoutUseCase _logoutUseCase;
  final DeleteAccountUseCase _deleteAccountUseCase;

  ProfileBloc({
    required SaveUserProfile saveUserProfile,
    required GetUserProfile getUserProfile,
    required LogoutUseCase logoutUseCase,
    required DeleteAccountUseCase deleteAccountUseCase,
  })  : _saveUserProfile = saveUserProfile,
        _getUserProfile = getUserProfile,
        _logoutUseCase = logoutUseCase,
        _deleteAccountUseCase = deleteAccountUseCase,
        super(const ProfileState()) {
    on<FetchProfileData>(_onFetchProfileData);
    on<FetchUserDetails>(_onFetchUserData);
    on<LoadProfileData>(_loadProfileData);
    on<UpdateImageUrl>(_updateProfileImage);

    // Registering new event handlers
    on<ProfileTitleChanged>((event, emit) => emit(state.copyWith(title: event.title)));
    on<ProfileFirstNameChanged>((event, emit) => emit(state.copyWith(firstName: event.firstName)));
    on<ProfileLastNameChanged>((event, emit) => emit(state.copyWith(lastName: event.lastName)));
    on<AddressLineOneChanged>((event, emit) => emit(_validate(state.copyWith(addressLineOne: event.addressLineOne))));
    on<AddressLineTwoChanged>((event, emit) => emit(_validate(state.copyWith(addressLineTwo: event.addressLineTwo))));
    on<PanCardChanged>((event, emit) => emit(_validate(state.copyWith(panCard: event.panCard))));

    // Retained event handlers
    on<OccupationChanged>((event, emit) => emit(_validate(state.copyWith(occupation: event.occupation))));
    on<ProfileDobChanged>(_onProfileDobChanged);
    on<ProfileGenderChanged>((event, emit) => emit(_validate(state.copyWith(gender: event.gender))));
    on<EmailChanged>((event, emit) => emit(_validate(state.copyWith(email: event.email))));
    on<StateChanged>((event, emit) => emit(_validate(state.copyWith(state: event.state))));
    on<CityChanged>((event, emit) => emit(_validate(state.copyWith(city: event.city))));
    on<ZipCodeChanged>((event, emit) => emit(_validate(state.copyWith(zipCode: event.zipCode))));
    on<MobileNumberChanged>((event, emit) => emit(_validate(state.copyWith(phoneNumber: event.mobileNumber))));
    on<DateOfBirthChanged>((event, emit) => emit(_validate(state.copyWith(dateOfBirth: event.dateOfBirth))));
    on<DateOfAnniversaryChanged>((event, emit) => emit(_validate(state.copyWith(dateOfAnniversary: event.dateOfAnniversary))));
    on<EditFormSubmitted>(_onEditFormSubmitted);
    on<ProfileSubmitted>(_onProfileSubmitted);
    on<LogoutEvent>(_onLogout);
    on<DeleteAccountEvent>(_onDeleteAccount);
  }

  void _onProfileDobChanged(ProfileDobChanged event, Emitter<ProfileState> emit) {
    DateTime? parsedDob;
    String? dateOfBirthError;

    if (event.dob.isNotEmpty) {
      try {
        final formatter = DateFormat('dd/MM/yyyy');
        parsedDob = formatter.parseStrict(event.dob);
        dateOfBirthError = LocalDateUtils.validateAge(dateOfBirth: parsedDob);
      } catch (e) {
        dateOfBirthError = 'Invalid date format. Please use DD/MM/YYYY.';
      }
    } else {
      dateOfBirthError = 'Date of birth cannot be empty.';
    }

    emit(state.copyWith(
        dob: event.dob,
        dateOfBirth: parsedDob,
        dateOfBirthError: dateOfBirthError
    ));
  }

  Future<void> _onProfileSubmitted(ProfileSubmitted event, Emitter<ProfileState> emit) async {
    if (state.firstName.isEmpty || state.lastName.isEmpty || state.dob.isEmpty || state.gender.isEmpty) {
      emit(state.copyWith(formStatus: FormSubmissionStatus.failure, errorMessage: 'Please fill all mandatory fields.'));
      emit(state.copyWith(formStatus: FormSubmissionStatus.initial));
      return;
    }
    emit(state.copyWith(formStatus: FormSubmissionStatus.inProgress));
    try {
      final dateOfBirth = DateFormat('dd/MM/yyyy').parse(state.dob);
      final readData = sl<ReadSecureDataUseCase>();
      final cityName = await readData(key: SharedPreferenceKeys.userCityName);
      final mobile = await readData(key: SharedPreferenceKeys.userPhone);

      final profile = UserProfile(
          title: state.title,
          firstName: state.firstName,
          lastName: state.lastName,
          dateOfBirth: dateOfBirth,
          gender: state.gender,
          profileImage: state.profileImageUrl,
          cityName: cityName ?? "",
          mobile: mobile ?? ""
      );

      final result = await _saveUserProfile(profile, "first");

      result.fold(
            (failure) => emit(state.copyWith(formStatus: FormSubmissionStatus.failure, errorMessage: 'Error saving profile.')),
            (data) => emit(state.copyWith(
            formStatus: FormSubmissionStatus.success,
            saveProfileEntity: SaveProfileEntity(
                savedMessage: data.savedMessage,
                isWelcomeBonusGiven: data.isWelcomeBonusGiven,
                welcomeBonusCoinsGiven: data.welcomeBonusCoinsGiven))),
      );
    } catch (e) {
      emit(state.copyWith(formStatus: FormSubmissionStatus.failure, errorMessage: 'Invalid date format or error processing profile.'));
    }
  }

  Future<void> _onEditFormSubmitted(EditFormSubmitted event, Emitter<ProfileState> emit) async {
    final validatedState = _validate(state);
    emit(validatedState);

    if (!validatedState.isFormValid) {
      emit(state.copyWith(formStatus: FormSubmissionStatus.invalid));
      await Future.delayed(const Duration(milliseconds: 100));
      emit(state.copyWith(formStatus: FormSubmissionStatus.initial));
      return;
    }
    emit(state.copyWith(formStatus: FormSubmissionStatus.inProgress));
    try {
      final readData = sl<ReadSecureDataUseCase>();
      final cityName = await readData(key: SharedPreferenceKeys.userCityName);
      final mobile = await readData(key: SharedPreferenceKeys.userPhone);

      final profile = UserProfile(
          title: state.title,
          firstName: state.firstName,
          lastName: state.lastName,
          dateOfBirth: state.dateOfBirth ?? DateTime.now(),
          email: state.email,
          state: state.state,
          addressLineOne: state.addressLineOne,
          addressLineTwo: state.addressLineTwo,
          zipCode: state.zipCode,
          gender: state.gender,
          occupation: state.occupation,
          dateOfAnniversary: state.dateOfAnniversary,
          profileImage: state.profileImageUrl,
          panCard: state.panCard,
          cityName:  cityName ?? "",
          mobile: mobile ?? "");

      final result = await _saveUserProfile(profile,"edit");

      result.fold(
              (failure) => emit(state.copyWith(formStatus: FormSubmissionStatus.failure, errorMessage: failure.message ?? "Error saving profile.")),
              (data) {
            emit(state.copyWith(
              formStatus: FormSubmissionStatus.success,
              saveProfileEntity: SaveProfileEntity(
                  savedMessage: data.savedMessage,
                  isWelcomeBonusGiven: data.isWelcomeBonusGiven,
                  welcomeBonusCoinsGiven: data.welcomeBonusCoinsGiven),
              originalTitle: state.title,
              originalFirstName: state.firstName,
              originalLastName: state.lastName,
              originalDateOfBirth: state.dateOfBirth,
              originalDateOfAnniversary: state.dateOfAnniversary,
              originalEmail: state.email,
              originalPhoneNumber: state.phoneNumber,
              originalGender: state.gender,
              originalOccupation: state.occupation,
              originalState: state.state,
              originalCity: state.city,
              originalZipCode: state.zipCode,
              originalAddressLineOne: state.addressLineOne,
              originalAddressLineTwo: state.addressLineTwo,
              originalPanCard: state.panCard,
            ));
          }
      );

    } catch (e) {
      emit(state.copyWith(formStatus: FormSubmissionStatus.failure, errorMessage: e.toString()));
    }
  }

  Future<void> _onFetchUserData(FetchUserDetails event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(fetchStatus: ProfileFetchStatus.loading));
    final readData = sl<ReadSecureDataUseCase>();
    final name = await readData(key: SharedPreferenceKeys.userName);
    final profileImage = await readData(key: SharedPreferenceKeys.userProfilePicture);
    final kycStatus = await readData(key: SharedPreferenceKeys.kycStatus);
    final nameParts = (name ?? "").split(' ');
    final firstName = nameParts.isNotEmpty ? nameParts.first : '';
    final lastName = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';


    emit(state.copyWith(
      firstName: firstName,
      lastName: lastName,
      profileImageUrl: profileImage ?? "",
      kycStatus: kycStatus == "0" || kycStatus == "" ? 0 : 1,
      fetchStatus: ProfileFetchStatus.success,
    ));
  }

  Future<void> _loadProfileData(LoadProfileData event, Emitter<ProfileState> emit) async {
    final readData = sl<ReadSecureDataUseCase>();
    // Read from default city (user's original city from onboarding)
    // This ensures profile always shows the user's actual city, not the temporary viewing city
    final userState = await readData(key: SharedPreferenceKeys.userDefaultStateName);
    final userCity = await readData(key: SharedPreferenceKeys.userDefaultCityName);

    emit(state.copyWith(
      title: event.profile.title,
      firstName: event.profile.firstName,
      lastName: event.profile.lastName,
      dateOfBirth: event.profile.dateOfBirth,
      phoneNumber: event.profile.mobile,
      gender: event.profile.gender.isEmpty ? 'Male' : event.profile.gender,
      email: clean(event.profile.email),
      city: userCity,
      state: userState,
      addressLineOne: clean(event.profile.addressLineOne),
      addressLineTwo: clean(event.profile.addressLineTwo),
      zipCode: clean(event.profile.zipCode),
      occupation: event.profile.occupation,
      dateOfAnniversary: event.profile.dateOfAnniversary,
      profileImageUrl: event.profile.profileImage,
      panCard: clean(event.profile.panCard),
      originalTitle: event.profile.title,
      originalFirstName: event.profile.firstName,
      originalLastName: event.profile.lastName,
      originalDateOfBirth: event.profile.dateOfBirth,
      originalPhoneNumber: event.profile.mobile,
      originalGender: event.profile.gender,
      originalEmail: clean(event.profile.email),
      originalCity: userCity,
      originalState: userState,
      kycStatus: event.profile.kycStatus,
      originalAddressLineOne: clean(event.profile.addressLineOne),
      originalAddressLineTwo: clean(event.profile.addressLineTwo),
      originalZipCode: clean(event.profile.zipCode),
      originalOccupation: event.profile.occupation,
      originalDateOfAnniversary: event.profile.dateOfAnniversary,
      originalProfileImageUrl: event.profile.profileImage,
      originalPanCard: clean(event.profile.panCard),
    ));
  }


  Future<void> _onFetchProfileData(FetchProfileData event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(fetchStatus: ProfileFetchStatus.loading));
    try {
      final useProfile = await _getUserProfile();
      emit(state.copyWith(
        fetchStatus: ProfileFetchStatus.success,
        user: useProfile.getOrElse(() => UserProfile(
          title: '',
          firstName: '',
          lastName: '',
          dateOfBirth: DateTime.now(),
          gender: '',
          profileImage: '',
          cityName: '',
          mobile: '',
        )),
      ));
    } catch (e) {
      emit(state.copyWith(
        fetchStatus: ProfileFetchStatus.failure,
        errorMessage: "Failed to fetch profile",
      ));
    }
  }

  void _onLogout(LogoutEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(logoutStatus: LogoutStatus.loading));
    try {
      await _logoutUseCase();
      final deleteAllData = sl<DeleteAllSecureDataUseCase>();
      final saveData = sl<SaveSecureDataUseCase>();
      final service = NotificationService();
      final fcmToken = await sl<ReadSecureDataUseCase>()(key: SharedPreferenceKeys.fcmToken);
      await deleteAllData();
      await service.clearAllNotifications();
      notificationNotifier.value = [];
      await saveData(key: SharedPreferenceKeys.fcmToken, value: fcmToken ?? '');
      emit(state.copyWith(logoutStatus: LogoutStatus.success));
    } catch (e) {
      emit(state.copyWith(
        logoutStatus: LogoutStatus.failure,
        errorMessage: "Failed to Logout: ${e.toString()}",
      ));
    }
  }

  Future<void> _onDeleteAccount(DeleteAccountEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(deleteAccountStatus: DeleteAccountStatus.loading));
    try {
      final result = await _deleteAccountUseCase();
      await result.fold(
        (failure) async {
          emit(state.copyWith(
            deleteAccountStatus: DeleteAccountStatus.failure,
            errorMessage: failure.message ?? "Failed to delete account",
          ));
        },
        (success) async {
          // Clear all data and logout after successful deletion
          final deleteAllData = sl<DeleteAllSecureDataUseCase>();
          final saveData = sl<SaveSecureDataUseCase>();
          final service = NotificationService();
          final fcmToken = await sl<ReadSecureDataUseCase>()(key: SharedPreferenceKeys.fcmToken);
          await deleteAllData();
          await service.clearAllNotifications();
          notificationNotifier.value = [];
          await saveData(key: SharedPreferenceKeys.fcmToken, value: fcmToken ?? '');
          emit(state.copyWith(deleteAccountStatus: DeleteAccountStatus.success));
        },
      );
    } catch (e) {
      emit(state.copyWith(
        deleteAccountStatus: DeleteAccountStatus.failure,
        errorMessage: "Failed to delete account: ${e.toString()}",
      ));
    }
  }

  ProfileState _validate(ProfileState state) {
    String? emailError;
    String? mobileNumberError;
    String? zipCodeError;
    String? dateOfBirthError;
    String? dateOfAnniversaryError;
    String? panCardError;

    if (state.email != null && state.email!.isNotEmpty) {
      emailError = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(state.email!)
          ? null : 'Enter a valid email address.';
    }

    if (state.phoneNumber != null && state.phoneNumber!.isNotEmpty) {
      mobileNumberError = RegExp(r'^\d{6,10}$').hasMatch(state.phoneNumber!)
          ? null : 'Must be 6 to 10 digits.';
    }

    if (state.zipCode != null && state.zipCode!.isNotEmpty) {
      zipCodeError = RegExp(r'^\d{6}$').hasMatch(state.zipCode!)
          ? null : 'Must be 6 digits.';
    }

    if (state.dateOfBirth != null) {
      dateOfBirthError = LocalDateUtils.validateAge(dateOfBirth: state.dateOfBirth);
    }

    if (state.dateOfBirth != null && state.dateOfAnniversary != null) {
      dateOfAnniversaryError = LocalDateUtils.validateAnniversary(
          dateOfAnniversary: state.dateOfAnniversary,
          dateOfBirth: state.dateOfBirth);
    }

    if(state.panCard != null && state.panCard!.isNotEmpty){
      panCardError = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$').hasMatch(state.panCard!)
          ? null : 'Enter a valid PAN Card number.';
    }

    return state.copyWith(
      emailError: emailError,
      mobileNumberError: mobileNumberError,
      zipCodeError: zipCodeError,
      dateOfBirthError: dateOfBirthError,
      dateOfAnniversaryError: dateOfAnniversaryError,
      panCardError: panCardError,
    );
  }

  FutureOr<void> _updateProfileImage(UpdateImageUrl event, Emitter<ProfileState> emit) {
    emit(_validate(state.copyWith(profileImageUrl: event.imageUrl)));
  }

  String? clean(String? value) {
    if (value == null || value.trim().toLowerCase() == 'null' || value.trim().isEmpty) {
      return null;
    }
    return value.trim();
  }
}