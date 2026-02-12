part of 'create_market_place_ad_bloc.dart';

enum FormStatus { initial, loading, success, failure, invalid }

class CreateMarketPlaceAdState extends Equatable {
  const CreateMarketPlaceAdState({
    this.status = FormStatus.initial,
    this.title = '',
    this.marketPlaceId = '',
    this.serviceCategoryId = '',
    this.sellingPrice,
    this.state ='',
    this.zipCode = '',
    this.cityName = '',
    this.phone = '',
    this.adsStartDate,
    this.adsEndDate,
    this.description= '',
    this.address = '',
    this.name,
    this.whatsAppNo,
    this.alternatePhone,
    this.email,
    this.images = const [],
    this.serviceCategory,
    this.serviceCategoriesList = const [],
    this.mobileNumberError,
    this.sellingPriceError,
    this.zipCodeError,
    this.startDateError,
    this.endDateError,
  });

  // Form status
  final FormStatus status;
  final String title;
  final String marketPlaceId;
  final String serviceCategoryId;
  final String? sellingPrice;
  final String state;
  final String zipCode;
  final String cityName;
  final String phone;
  final DateTime? adsStartDate;
  final DateTime? adsEndDate;
  final String? description;
  final String? address;
  final String? name;
  final String? whatsAppNo;
  final String? alternatePhone;
  final String? email;
  final List<String> images;
  final String? serviceCategory;
  final List<ServiceCategory> serviceCategoriesList;
  // --- Validation Errors ---
  final String? mobileNumberError;
  final String? sellingPriceError;
  final String? zipCodeError;
  final String? startDateError;
  final String? endDateError;


  bool get isFormValid =>
      title.isNotEmpty &&
          serviceCategoryId.isNotEmpty &&
          sellingPrice != null &&
          zipCode.isNotEmpty &&
          state.isNotEmpty &&
          adsStartDate != null &&
          adsEndDate != null &&
          cityName.isNotEmpty &&
          phone.isNotEmpty &&
          mobileNumberError == null &&
          zipCodeError == null;


  CreateMarketPlaceAdState copyWith({
    FormStatus? status,
    String? title,
    String? marketPlaceId,
    String? serviceCategoryId,
    String? sellingPrice,
    String? description,
    String? state,
    String? zipCode,
    String? cityName,
    String? address,
    String? name,
    String? phone,
    String? whatsAppNo,
    String? alternatePhone,
    String? email,
    List<String>? images,
    String? serviceCategory,
    List<ServiceCategory>? serviceCategoriesList,
    DateTime? adsStartDate,
    DateTime? adsEndDate,
    String? mobileNumberError,
    String? sellingPriceError,
    String? zipCodeError,
    String? startDateError,
    String? endDateError,
  }) => CreateMarketPlaceAdState(
      status: status ?? this.status,
      title: title ?? this.title,
      marketPlaceId: marketPlaceId ?? this.marketPlaceId,
      serviceCategoryId: serviceCategoryId ?? this.serviceCategoryId,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      description: description ?? this.description,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      cityName: cityName ?? this.cityName,
      address: address ?? this.address,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      whatsAppNo: whatsAppNo ?? this.whatsAppNo,
      alternatePhone: alternatePhone ?? this.alternatePhone,
      email: email ?? this.email,
      images: images ?? this.images,
      serviceCategory: serviceCategory ?? this.serviceCategory,
      serviceCategoriesList: serviceCategoriesList ?? this.serviceCategoriesList,
      adsStartDate: adsStartDate ?? this.adsStartDate,
      adsEndDate: adsEndDate ?? this.adsEndDate,
      mobileNumberError: mobileNumberError,
      sellingPriceError: sellingPriceError,
      zipCodeError: zipCodeError,
      startDateError: startDateError,
      endDateError: endDateError,
    );

  @override
  List<Object?> get props => [
    status,
    title,
    marketPlaceId,
    serviceCategoryId,
    sellingPrice,
    description,
    state,
    zipCode,
    cityName,
    address,
    name,
    phone,
    whatsAppNo,
    alternatePhone,
    email,
    images,
    serviceCategory,
    serviceCategoriesList,
    adsStartDate,
    adsEndDate,
    mobileNumberError,
    sellingPriceError,
    zipCodeError,
    startDateError,
    endDateError,
  ];
}