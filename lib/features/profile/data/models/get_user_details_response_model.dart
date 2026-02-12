class GetUserDetailsResponseModel {
  GetUserDetailsResponseModel({
      this.success, 
      this.message, 
      this.data,});

  GetUserDetailsResponseModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  bool? success;
  String? message;
  Data? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

class Data {
  Data({
      this.id,
      this.title,
      this.firstName,
      this.lastName,
      this.kycStatus,
      this.pan,
      this.phone, 
      this.referralCode,
      this.dateOfBirth, 
      this.gender,
      this.email,
      this.zipCode,
      this.profilePicture, 
      this.dateOfAnniversary, 
      this.occupation, 
      this.address,
      this.addressTwo,
      this.roleId, 
      this.isActive,
      this.cityId,});

  Data.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    kycStatus = json['kycStatus'];
    pan = json['pan'];
    phone = json['phone'];
    referralCode = json['referral_code'];
    dateOfBirth = json['date_of_birth'];
    gender = json['gender'];
    email = json['email'];
    zipCode = json['zipCode'];
    profilePicture = json['profile_picture'];
    dateOfAnniversary = json['date_of_anniversary'];
    occupation = json['occupation'];
    address = json['address'];
    addressTwo = json['address2'];
    roleId = json['role_id'];
    isActive = json['is_active'];
    cityId = json['cityId'];
  }
  String? id;
  String? title;
  String? firstName;
  String? lastName;
  num? kycStatus;
  String? pan;
  String? phone;
  String? referralCode;
  String? dateOfBirth;
  String? gender;
  String? email;
  String? zipCode;
  String? profilePicture;
  String? dateOfAnniversary;
  String? occupation;
  String? address;
  String? addressTwo;
  int? roleId;
  int? isActive;
  String? cityId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['phone'] = phone;
    map['referral_code'] = referralCode;
    map['title'] = title;
    map['firstName'] = firstName;
    map['lastName'] = lastName;
    map['kycStatus'] = kycStatus;
    map['pan'] = pan;
    map['date_of_birth'] = dateOfBirth;
    map['gender'] = gender;
    map['email'] = email;
    map['zip_code'] = zipCode;
    map['profile_picture'] = profilePicture;
    map['date_of_anniversary'] = dateOfAnniversary;
    map['occupation'] = occupation;
    map['address'] = address;
    map['address2'] = addressTwo;
    map['role_id'] = roleId;
    map['is_active'] = isActive;
    map['cityId'] = cityId;
    return map;
  }

}