class ClassifiedAdGetAllResponseModel {
  ClassifiedAdGetAllResponseModel({
      this.success, 
      this.message, 
      this.data, 
      this.timestamp,});

  ClassifiedAdGetAllResponseModel.fromJson(dynamic json) {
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
      this.result, 
      this.total,});

  Data.fromJson(dynamic json) {
    if (json['result'] != null) {
      result = [];
      json['result'].forEach((v) {
        result?.add(Result.fromJson(v));
      });
    }
    total = json['total'];
  }
  List<Result>? result;
  int? total;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (result != null) {
      map['result'] = result?.map((v) => v.toJson()).toList();
    }
    map['total'] = total;
    return map;
  }

}

class Result {
  Result({
      this.id, 
      this.customerId, 
      this.jobTitle, 
      this.phone, 
      this.alternatePhone, 
      this.whatsAppNo, 
      this.icon, 
      this.email, 
      this.companyOrShopName, 
      this.stateId, 
      this.zipCode, 
      this.cityName, 
      this.address, 
      this.salaryPerMonth, 
      this.position, 
      this.experience, 
      this.aboutRole, 
      this.status, 
      this.cityId, 
      this.rejectionReason, 
      this.uniqueId, 
      this.adsStartDate, 
      this.adsEndDate, 
      this.updatedBy, 
      this.isActive, 
      this.isDeleted,});

  Result.fromJson(dynamic json) {
    id = json['id'];
    customerId = json['customerId'];
    jobTitle = json['jobTitle'];
    phone = json['phone'];
    alternatePhone = json['alternatePhone'];
    whatsAppNo = json['whatsAppNo'];
    icon = json['icon'];
    email = json['email'];
    companyOrShopName = json['companyOrShopName'];
    stateId = json['stateId'];
    zipCode = json['zipCode'];
    cityName = json['cityName'];
    address = json['address'];
    salaryPerMonth = json['salaryPerMonth'];
    position = json['position'];
    experience = json['experience'];
    aboutRole = json['aboutRole'];
    status = json['status'];
    cityId = json['cityId'];
    rejectionReason = json['rejectionReason'];
    uniqueId = json['uniqueId'];
    adsStartDate = json['adsStartDate'];
    adsEndDate = json['adsEndDate'];
    updatedBy = json['updatedBy'];
    isActive = json['isActive'];
    isDeleted = json['isDeleted'];
  }
  String? id;
  String? customerId;
  String? jobTitle;
  String? phone;
  String? alternatePhone;
  String? whatsAppNo;
  String? icon;
  String? email;
  String? companyOrShopName;
  int? stateId;
  String? zipCode;
  String? cityName;
  String? address;
  String? salaryPerMonth;
  String? position;
  int? experience;
  String? aboutRole;
  String? status;
  String? cityId;
  String? rejectionReason;
  String? uniqueId;
  String? adsStartDate;
  String? adsEndDate;
  String? updatedBy;
  bool? isActive;
  bool? isDeleted;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['customerId'] = customerId;
    map['jobTitle'] = jobTitle;
    map['phone'] = phone;
    map['alternatePhone'] = alternatePhone;
    map['whatsAppNo'] = whatsAppNo;
    map['icon'] = icon;
    map['email'] = email;
    map['companyOrShopName'] = companyOrShopName;
    map['stateId'] = stateId;
    map['zipCode'] = zipCode;
    map['cityName'] = cityName;
    map['address'] = address;
    map['salaryPerMonth'] = salaryPerMonth;
    map['position'] = position;
    map['experience'] = experience;
    map['aboutRole'] = aboutRole;
    map['status'] = status;
    map['cityId'] = cityId;
    map['rejectionReason'] = rejectionReason;
    map['uniqueId'] = uniqueId;
    map['adsStartDate'] = adsStartDate;
    map['adsEndDate'] = adsEndDate;
    map['updatedBy'] = updatedBy;
    map['isActive'] = isActive;
    map['isDeleted'] = isDeleted;
    return map;
  }

}