class MyRoleRequestModel {
  MyRoleRequestModel({
    String? fullName,
    String? phone,
    String? whatsappNo,
    String? instagram,
    String? facebook,
    String? youtube,
    String? icon,
    String? email,
    String? secondaryMobileNumber,
    String? description,
    String? serviceCategoryId,
    num? totalExperience,
    String? chargesStartFrom,
    String? preferableWorkArea,
    List<String>? preferableWorkAddress,
    List<String>? openDays,
    String? openingTime,
    String? closingTime,
    String? aadhaarNumber,
    String? aadhaarUrl,
    List<String>? storeImages,
    List<String>? testimonial,
    List<String>? internalNotes,
  }) {
    _fullName = fullName;
    _phone = phone;
    _whatsappNo = whatsappNo;
    _instagram = instagram;
    _facebook = facebook;
    _youtube = youtube;
    _icon = icon;
    _email = email;
    _secondaryMobileNumber = secondaryMobileNumber;
    _description = description;
    _serviceCategoryId = serviceCategoryId;
    _totalExperience = totalExperience;
    _chargesStartFrom = chargesStartFrom;
    _preferableWorkArea = preferableWorkArea;
    _preferableWorkAddress = preferableWorkAddress;
    _openDays = openDays;
    _openingTime = openingTime;
    _closingTime = closingTime;
    _aadhaarNumber = aadhaarNumber;
    _aadhaarUrl = aadhaarUrl;
    _storeImages = storeImages;
    _testimonial = testimonial;
    _internalNotes = internalNotes;
  }

  MyRoleRequestModel.fromJson(dynamic json) {
    _fullName = json['fullName'];
    _whatsappNo = json['whatsappNo'];
    _instagram = json['instagram'];
    _facebook = json['facebook'];
    _youtube = json['youtube'];
    _phone = json['phone'];
    _icon = json['icon'];
    _email = json['email'];
    _secondaryMobileNumber = json['secondaryMobileNumber'];
    _description = json['description'];
    _serviceCategoryId = json['serviceCategoryId'];
    _totalExperience = json['totalExperience'];
    _chargesStartFrom = json['chargesStartFrom'];
    _preferableWorkArea = json['preferableWorkArea'];
    _preferableWorkAddress =
        json['preferableWorkAddress'] != null
            ? json['preferableWorkAddress'].cast<String>()
            : [];
    _openDays = json['openDays'] != null ? json['openDays'].cast<String>() : [];
    _openingTime = json['openingTime'];
    _closingTime = json['closingTime'];
    _aadhaarNumber = json['aadhaarNumber'];
    _aadhaarUrl = json['aadhaarUrl'];
    _storeImages =
        json['storeImages'] != null ? json['storeImages'].cast<String>() : [];
    _testimonial =
        json['testimonial'] != null ? json['testimonial'].cast<String>() : [];
    _internalNotes =
        json['internalNotes'] != null
            ? json['internalNotes'].cast<String>()
            : [];
  }

  String? _fullName;
  String? _phone;
  String? _whatsappNo;
  String? _instagram;
  String? _facebook;
  String? _youtube;
  String? _icon;
  String? _email;
  String? _secondaryMobileNumber;
  String? _description;
  String? _serviceCategoryId;
  num? _totalExperience;
  String? _chargesStartFrom;
  String? _preferableWorkArea;
  List<String>? _preferableWorkAddress;
  List<String>? _openDays;
  String? _openingTime;
  String? _closingTime;
  String? _aadhaarNumber;
  String? _aadhaarUrl;
  List<String>? _storeImages;
  List<String>? _testimonial;
  List<String>? _internalNotes;

  MyRoleRequestModel copyWith({
    String? fullName,
    String? phone,
    String? whatsappNo,
    String? instagram,
    String? facebook,
    String? youtube,
    String? icon,
    String? email,
    String? secondaryMobileNumber,
    String? description,
    String? serviceCategoryId,
    num? totalExperience,
    String? chargesStartFrom,
    String? preferableWorkArea,
    List<String>? preferableWorkAddress,
    List<String>? openDays,
    String? openingTime,
    String? closingTime,
    String? aadhaarNumber,
    String? aadhaarUrl,
    List<String>? storeImages,
    List<String>? testimonial,
    List<String>? internalNotes,
  }) => MyRoleRequestModel(
    fullName: fullName ?? _fullName,
    phone: phone ?? _phone,
    whatsappNo: whatsappNo ?? _whatsappNo,
    instagram: instagram ?? _instagram,
    facebook: facebook ?? _facebook,
    youtube: youtube ?? _youtube,
    icon: icon ?? _icon,
    email: email ?? _email,
    secondaryMobileNumber: secondaryMobileNumber ?? _secondaryMobileNumber,
    description: description ?? _description,
    serviceCategoryId: serviceCategoryId ?? _serviceCategoryId,
    totalExperience: totalExperience ?? _totalExperience,
    chargesStartFrom: chargesStartFrom ?? _chargesStartFrom,
    preferableWorkArea: preferableWorkArea ?? _preferableWorkArea,
    preferableWorkAddress: preferableWorkAddress ?? _preferableWorkAddress,
    openDays: openDays ?? _openDays,
    openingTime: openingTime ?? _openingTime,
    closingTime: closingTime ?? _closingTime,
    aadhaarNumber: aadhaarNumber ?? _aadhaarNumber,
    aadhaarUrl: aadhaarUrl ?? _aadhaarUrl,
    storeImages: storeImages ?? _storeImages,
    testimonial: testimonial ?? _testimonial,
    internalNotes: internalNotes ?? _internalNotes,
  );

  String? get fullName => _fullName;

  String? get phone => _phone;

  String? get whatsappNo => _whatsappNo;

  String? get instagram => _instagram;

  String? get facebook => _facebook;

  String? get youtube => _youtube;

  String? get icon => _icon;

  String? get email => _email;

  String? get secondaryMobileNumber => _secondaryMobileNumber;

  String? get description => _description;

  String? get serviceCategoryId => _serviceCategoryId;

  num? get totalExperience => _totalExperience;

  String? get chargesStartFrom => _chargesStartFrom;

  String? get preferableWorkArea => _preferableWorkArea;

  List<String>? get preferableWorkAddress => _preferableWorkAddress;

  List<String>? get openDays => _openDays;

  String? get openingTime => _openingTime;

  String? get closingTime => _closingTime;

  String? get aadhaarNumber => _aadhaarNumber;

  String? get aadhaarUrl => _aadhaarUrl;

  List<String>? get storeImages => _storeImages;

  List<String>? get testimonial => _testimonial;

  List<String>? get internalNotes => _internalNotes;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};

    void addIfNotNull(String key, dynamic value) {
      if (value != null) map[key] = value;
    }

    addIfNotNull('fullName', _fullName);
    addIfNotNull('phone', _phone);
    addIfNotNull('whatsappNo', _whatsappNo);
    addIfNotNull('instagram', _instagram);
    addIfNotNull('facebook', _facebook);
    addIfNotNull('youtube', _youtube);
    addIfNotNull('icon', _icon);
    addIfNotNull('email', _email);
    addIfNotNull('secondaryMobileNumber', _secondaryMobileNumber);
    addIfNotNull('description', _description);
    addIfNotNull('serviceCategoryId', _serviceCategoryId);
    addIfNotNull('totalExperience', _totalExperience);
    addIfNotNull('chargesStartFrom', _chargesStartFrom);
    addIfNotNull('preferableWorkArea', _preferableWorkArea);
    addIfNotNull('preferableWorkAddress', _preferableWorkAddress);
    addIfNotNull('openDays', _openDays);
    addIfNotNull('openingTime', _openingTime);
    addIfNotNull('closingTime', _closingTime);
    addIfNotNull('aadhaarNumber', _aadhaarNumber);
    addIfNotNull('aadhaarUrl', _aadhaarUrl);
    addIfNotNull('storeImages', _storeImages);
    addIfNotNull('testimonial', _testimonial);
    addIfNotNull('internalNotes', _internalNotes);
    return map;
  }
}
