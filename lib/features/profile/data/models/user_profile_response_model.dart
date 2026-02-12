class UserProfileResponseModel {
  UserProfileResponseModel({
      this.success, 
      this.message, 
      this.data, 
      this.timestamp,});

  UserProfileResponseModel.fromJson(dynamic json) {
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
      this.customer, 
      this.isWelcomeBonusGiven, 
      this.welcomeBonusCoinsGiven,});

  Data.fromJson(dynamic json) {
    customer = json['customer'] != null ? Customer.fromJson(json['customer']) : null;
    isWelcomeBonusGiven = json['isWelcomeBonusGiven'];
    welcomeBonusCoinsGiven = json['welcomeBonusCoinsGiven'];
  }
  Customer? customer;
  bool? isWelcomeBonusGiven;
  num? welcomeBonusCoinsGiven;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (customer != null) {
      map['customer'] = customer?.toJson();
    }
    map['isWelcomeBonusGiven'] = isWelcomeBonusGiven;
    map['welcomeBonusCoinsGiven'] = welcomeBonusCoinsGiven;
    return map;
  }

}

class Customer {
  Customer({
      this.id, 
      this.phone, 
      this.referralCode, 
      this.referredById, 
      this.name, 
      this.dateOfBirth, 
      this.gender, 
      this.profilePicture, 
      this.dateOfAnniversary, 
      this.occupation, 
      this.address, 
      this.roleId, 
      this.role, 
      this.isActive, 
      this.isDeleted,});

  Customer.fromJson(dynamic json) {
    id = json['id'];
    phone = json['phone'];
    referralCode = json['referral_code'];
    referredById = json['referred_by_id'];
    name = json['name'];
    dateOfBirth = json['date_of_birth'];
    gender = json['gender'];
    profilePicture = json['profile_picture'];
    dateOfAnniversary = json['date_of_anniversary'];
    occupation = json['occupation'];
    address = json['address'];
    roleId = json['role_id'];
    role = json['role'] != null ? Role.fromJson(json['role']) : null;
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
  }
  String? id;
  String? phone;
  String? referralCode;
  String? referredById;
  String? name;
  String? dateOfBirth;
  String? gender;
  String? profilePicture;
  String? dateOfAnniversary;
  String? occupation;
  String? address;
  int? roleId;
  Role? role;
  int? isActive;
  int? isDeleted;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['phone'] = phone;
    map['referral_code'] = referralCode;
    map['referred_by_id'] = referredById;
    map['name'] = name;
    map['date_of_birth'] = dateOfBirth;
    map['gender'] = gender;
    map['profile_picture'] = profilePicture;
    map['date_of_anniversary'] = dateOfAnniversary;
    map['occupation'] = occupation;
    map['address'] = address;
    map['role_id'] = roleId;
    if (role != null) {
      map['role'] = role?.toJson();
    }
    map['is_active'] = isActive;
    map['is_deleted'] = isDeleted;
    return map;
  }

}

class Role {
  Role({
      this.id, 
      this.name, 
      this.roleType, 
      this.description, 
      this.isActive, 
      this.isDeleted,});

  Role.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    roleType = json['role_type'];
    description = json['description'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
  }
  int? id;
  String? name;
  String? roleType;
  String? description;
  bool? isActive;
  bool? isDeleted;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['role_type'] = roleType;
    map['description'] = description;
    map['is_active'] = isActive;
    map['is_deleted'] = isDeleted;
    return map;
  }

}