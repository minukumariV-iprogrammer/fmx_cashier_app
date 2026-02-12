import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/shared_preference_keys.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../../core/utils/ui_utils.dart';
import '../../../../home/domain/entities/service_category.dart';
import '../../../domain/entities/market_place_ad.dart';
import '../../../domain/usecase/create_market_place_ad.dart';

part 'create_market_place_ad_event.dart';
part 'create_market_place_ad_state.dart';

class CreateMarketPlaceAdBloc extends Bloc<CreateMarketPlaceAdEvent, CreateMarketPlaceAdState> {
  final CreateMarketPlaceAds _createMarketPlaceAds;
  CreateMarketPlaceAdBloc({required CreateMarketPlaceAds createMarketPlaceAds})
      : _createMarketPlaceAds = createMarketPlaceAds, super(const CreateMarketPlaceAdState()) {
    on<TitleChanged>(_onTitleChanged);
    on<CategoryChanged>(_onCategoryChanged);
    on<SellingPriceChanged>(_onSellingPriceChanged);
    on<AboutChanged>(_onAboutChanged);
    on<StateChanged>(_onStateChanged);
    on<ZipCodeChanged>(_onZipCodeChanged);
    on<CityChanged>(_onCityChanged);
    on<AddressChanged>(_onAddressChanged);
    on<MobileNumberChanged>(_onMobileNumberChanged);
    on<AlternateMobileChanged>(_onAlternateMobileChanged);
    on<WhatsappNumberChanged>(_onWhatsappNumberChanged);
    on<StartDateChanged>(_onStartDateChanged);
    on<EndDateChanged>(_onEndDateChanged);
    on<FormSubmitted>(_onFormSubmitted);
    on<LoadPreData>(_onLoadPreData);
    on<AddProductImage>(_onAddProductImage);
    on<ResetForm>(_onResetForm);
  }


  Future<void> _onLoadPreData(LoadPreData event, Emitter<CreateMarketPlaceAdState> emit) async {
    final readData = sl<ReadSecureDataUseCase>();
    final userCity = await readData(key: SharedPreferenceKeys.userCityName);
    final userState = await readData(key: SharedPreferenceKeys.userStateName);
    final mobileNumber = await readData(key: SharedPreferenceKeys.userPhone);
    // emit(_validate(state.copyWith(cityName: userCity, state: userState, phone: mobileNumber, serviceCategoriesList: event.serviceCategoriesList)));
    emit(_validate(state.copyWith(
      cityName: userCity?.capitalize(),
      state: userState?.capitalize(),
      phone: mobileNumber,
      serviceCategoriesList: event.serviceCategoriesList,
    )));
  }


  CreateMarketPlaceAdState _validate(CreateMarketPlaceAdState state) {
    String? sellingPriceError;
    String? mobileNumberError;
    String? zipCodeError;
    String? startDateError;
    String? endDateError;

    final price = double.tryParse(state.sellingPrice ?? '');

    if (state.sellingPrice == null || state.sellingPrice!.trim().isEmpty) {
      sellingPriceError = null;
    } else if (price == null) {
      sellingPriceError = 'Please enter a valid number.';
    } else if (price <= 0) {
      sellingPriceError = 'Must be greater than zero.';
    } else {
      sellingPriceError = null;
    }

    if(state.alternatePhone != null && state.alternatePhone!.isNotEmpty){
      if(state.phone == state.alternatePhone){
        mobileNumberError = 'Mobile number and alternate mobile number cannot be same';
      }
    }

    // Zip Code Validation

    if (state.zipCode.isNotEmpty && !RegExp(r'^\d{1,6}$').hasMatch(state.zipCode)) {
      zipCodeError = 'Must be up to 6 digits.';
    }
    // Date Validation
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);

    if (state.adsStartDate != null && state.adsStartDate!.isBefore(tomorrow)) {
      startDateError = 'Start date must be tomorrow or later.';
    }

    if (state.adsStartDate != null && state.adsEndDate != null && !state.adsEndDate!.isAfter(state.adsStartDate!)) {
      endDateError = 'End date must be after the start date.';
    }
    return state.copyWith(
      mobileNumberError: mobileNumberError,
      zipCodeError: zipCodeError,
      startDateError: startDateError,
      endDateError: endDateError,
      sellingPriceError: sellingPriceError,
    );
  }
  void _onTitleChanged(TitleChanged event, Emitter<CreateMarketPlaceAdState> emit) => emit(_validate(state.copyWith(title: event.title)));
  void _onCategoryChanged(CategoryChanged event, Emitter<CreateMarketPlaceAdState> emit) => emit(_validate(state.copyWith(serviceCategoryId: event.category.id,serviceCategory: event.category.name)));
  void _onSellingPriceChanged(SellingPriceChanged event, Emitter<CreateMarketPlaceAdState> emit) => emit(_validate(state.copyWith(sellingPrice: event.sellingPrice)));
  void _onAboutChanged(AboutChanged event, Emitter<CreateMarketPlaceAdState> emit) => emit(_validate(state.copyWith(description: event.about)));
  void _onStateChanged(StateChanged event, Emitter<CreateMarketPlaceAdState> emit) => emit(_validate(state.copyWith(state: event.state)));
  void _onZipCodeChanged(ZipCodeChanged event, Emitter<CreateMarketPlaceAdState> emit) => emit(_validate(state.copyWith(zipCode: event.zipCode)));
  void _onCityChanged(CityChanged event, Emitter<CreateMarketPlaceAdState> emit) => emit(_validate(state.copyWith(cityName: event.city)));
  void _onAddressChanged(AddressChanged event, Emitter<CreateMarketPlaceAdState> emit) => emit(_validate(state.copyWith(address: event.address)));
  void _onMobileNumberChanged(MobileNumberChanged event, Emitter<CreateMarketPlaceAdState> emit) => emit(_validate(state.copyWith(phone: event.mobileNumber)));
  void _onAlternateMobileChanged(AlternateMobileChanged event, Emitter<CreateMarketPlaceAdState> emit) => emit(_validate(state.copyWith(alternatePhone: event.alternateMobile)));
  void _onWhatsappNumberChanged(WhatsappNumberChanged event, Emitter<CreateMarketPlaceAdState> emit) => emit(_validate(state.copyWith(whatsAppNo: event.whatsappNumber)));
  void _onStartDateChanged(StartDateChanged event, Emitter<CreateMarketPlaceAdState> emit) => emit(_validate(state.copyWith(adsStartDate: event.startDate)));
  void _onEndDateChanged(EndDateChanged event, Emitter<CreateMarketPlaceAdState> emit) => emit(_validate(state.copyWith(adsEndDate: event.endDate)));
  Future<void> _onFormSubmitted(FormSubmitted event, Emitter<CreateMarketPlaceAdState> emit) async {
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
      final marketPlaceAd = MarketplaceProductAd(
        title: state.title,
        description: state.description,
        serviceCategoryId: state.serviceCategoryId,
        sellingPrice: num.parse(state.sellingPrice ?? '0'),
        zipCode: state.zipCode,
        address: state.address,
        phone: state.phone,
        alternatePhone: state.alternatePhone,
        whatsAppNo: state.whatsAppNo,
        images: state.images,
        adsStartDate: state.adsStartDate ?? DateTime.now(),
        adsEndDate: state.adsEndDate ?? DateTime.now(),
        cityName: state.cityName,
      );

      final result = await _createMarketPlaceAds(marketPlaceAd);
      result.fold(
            (failure) {
          emit(state.copyWith(status: FormStatus.failure));
        },
            (classifiedAd) {
              emit(state.copyWith(status: FormStatus.success, marketPlaceId: classifiedAd.uniqueId));
        },
      );
    } catch (e) {
      emit(state.copyWith(status: FormStatus.failure));
    }
  }

  void _onAddProductImage(AddProductImage event, Emitter<CreateMarketPlaceAdState> emit) {
    final updatedStoreImages = List<String>.from(state.images);
    updatedStoreImages.add(event.productImages);
    emit(_validate(state.copyWith(images: updatedStoreImages)));
  }

  FutureOr<void> _onResetForm(ResetForm event, Emitter<CreateMarketPlaceAdState> emit) {
    emit(state.copyWith(status: FormStatus.initial));
  }
}