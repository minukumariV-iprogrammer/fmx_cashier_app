class ClassifiedAdCreateRequestModel {
  ClassifiedAdCreateRequestModel({
      this.icon, 
      this.jobTitle, 
      this.companyOrShopName, 
      this.experience, 
      this.position, 
      this.salaryPerMonth, 
      this.aboutRole, 
      this.stateId, 
      this.zipCode, 
      this.cityName, 
      this.address, 
      this.phone, 
      this.alternatePhone, 
      this.whatsAppNo, 
      this.email, 
      this.adsStartDate, 
      this.adsEndDate,});

  ClassifiedAdCreateRequestModel.fromJson(dynamic json) {
    icon = json['icon'];
    jobTitle = json['jobTitle'];
    companyOrShopName = json['companyOrShopName'];
    experience = json['experience'];
    position = json['position'];
    salaryPerMonth = json['salaryPerMonth'];
    aboutRole = json['aboutRole'];
    stateId = json['stateId'];
    zipCode = json['zipCode'];
    cityName = json['cityName'];
    address = json['address'];
    phone = json['phone'];
    alternatePhone = json['alternatePhone'];
    whatsAppNo = json['whatsAppNo'];
    email = json['email'];
    adsStartDate = json['adsStartDate'];
    adsEndDate = json['adsEndDate'];
  }
  String? icon;
  String? jobTitle;
  String? companyOrShopName;
  num? experience;
  String? position;
  num? salaryPerMonth;
  String? aboutRole;
  num? stateId;
  String? zipCode;
  String? cityName;
  String? address;
  String? phone;
  String? alternatePhone;
  String? whatsAppNo;
  String? email;
  String? adsStartDate;
  String? adsEndDate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['icon'] = icon;
    map['jobTitle'] = jobTitle;
    map['companyOrShopName'] = companyOrShopName;
    map['experience'] = experience;
    map['position'] = position;
    map['salaryPerMonth'] = salaryPerMonth;
    map['aboutRole'] = aboutRole;
    map['stateId'] = stateId;
    map['zipCode'] = zipCode;
    map['cityName'] = cityName;
    map['address'] = address;
    map['phone'] = phone;
    map['alternatePhone'] = alternatePhone;
    map['whatsAppNo'] = whatsAppNo;
    map['email'] = email;
    map['adsStartDate'] = adsStartDate;
    map['adsEndDate'] = adsEndDate;
    removeNullValues(map);
    return map;
  }

  void removeNullValues(Map<String, dynamic> map) {
    map.removeWhere((key, value) => value == null);
  }

}