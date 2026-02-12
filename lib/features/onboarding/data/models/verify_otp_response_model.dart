class VerifyOtpResponseModel {
  VerifyOtpResponseModel({
      this.success, 
      this.message, 
      this.data, 
      this.timestamp,});

  VerifyOtpResponseModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    timestamp = json['timestamp'];
  }
  bool? success;
  String? message;
  Data? data;
  String? timestamp;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    map['timestamp'] = timestamp;
    return map;
  }

}

class Data {
  Data({
      this.accessToken, 
      this.refreshToken, 
      this.newUser, 
      this.profile,});

  Data.fromJson(dynamic json) {
    accessToken = json['accessToken'];
    refreshToken = json['refreshToken'];
    newUser = json['newUser'];
    profile = json['profile'] != null ? Profile.fromJson(json['profile']) : null;
  }
  String? accessToken;
  String? refreshToken;
  bool? newUser;
  Profile? profile;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['accessToken'] = accessToken;
    map['refreshToken'] = refreshToken;
    map['newUser'] = newUser;
    if (profile != null) {
      map['profile'] = profile?.toJson();
    }
    return map;
  }

}

class Profile {
  Profile({
      this.userDetails, 
      this.userRoles,});

  Profile.fromJson(dynamic json) {
    userDetails = json['user_details'] != null ? UserDetails.fromJson(json['user_details']) : null;
    if (json['user_roles'] != null) {
      userRoles = [];
      json['user_roles'].forEach((v) {
        userRoles?.add(UserRoles.fromJson(v));
      });
    }
  }
  UserDetails? userDetails;
  List<UserRoles>? userRoles;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (userDetails != null) {
      map['user_details'] = userDetails?.toJson();
    }
    if (userRoles != null) {
      map['user_roles'] = userRoles?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class UserRoles {
  UserRoles({
      this.id, 
      this.roleId, 
      this.name, 
      this.roleType, 
      this.cityId,
      this.cityName,
      this.stateName,
      this.isActive,});

  UserRoles.fromJson(dynamic json) {
    id = json['id'];
    roleId = json['role_id'];
    name = json['name'];
    roleType = json['role_type'];
    cityId = json['city_id'];
    cityName = json['city_name'];
    stateName = json['state_name'];
    isActive = json['is_active'];
  }
  String? id;
  num? roleId;
  String? name;
  String? roleType;
  String? cityId;
  String? cityName;
  String? stateName;
  bool? isActive;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['role_id'] = roleId;
    map['name'] = name;
    map['role_type'] = roleType;
    map['city_id'] = cityId;
    map['city_name'] = cityName;
    map['state_name'] = stateName;
    map['is_active'] = isActive;
    return map;
  }

}

class UserDetails {
  UserDetails({
    this.phone,
    this.firstName,
    this.lastName,
    this.title,
    this.kycStatus,
    this.referralCode,
    this.dateOfBirth,
    this.gender,
    this.email,
    this.pan,
    this.walletExists,
    this.profilePicture,});

  UserDetails.fromJson(dynamic json) {
    phone = json['phone'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    title = json['title'];
    kycStatus = json['kycStatus'];
    referralCode = json['referralCode'];
    dateOfBirth = json['dateOfBirth'];
    gender = json['gender'];
    email = json['email'];
    pan = json['pan'];
    walletExists = json['walletExists'];
    profilePicture = json['profilePicture'];
  }
  String? phone;
  String? firstName;
  String? lastName;
  String? title;
  num? kycStatus;
  dynamic referralCode;
  dynamic dateOfBirth;
  dynamic gender;
  dynamic profilePicture;
  dynamic email;
  dynamic pan;
  bool? walletExists;


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['phone'] = phone;
    map['firstName'] = firstName;
    map['lastName'] = lastName;
    map['title'] = title;
    map['kycStatus'] = kycStatus;
    map['referralCode'] = referralCode;
    map['dateOfBirth'] = dateOfBirth;
    map['gender'] = gender;
    map['profilePicture'] = profilePicture;
    map['email'] = email;
    map['pan'] = pan;
    map['walletExists'] = walletExists;
    return map;
  }
}