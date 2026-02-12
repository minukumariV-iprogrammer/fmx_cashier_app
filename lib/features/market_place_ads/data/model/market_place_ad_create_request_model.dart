class MarketPlaceAdCreateRequestModel {
  MarketPlaceAdCreateRequestModel({
      this.title, 
      this.categoryId, 
      this.sellingPrice, 
      this.description, 
      this.stateId, 
      this.zipCode, 
      this.cityName, 
      this.address, 
      this.name, 
      this.phone, 
      this.whatsAppNo,
      this.alternatePhone,
      this.email,
      this.images, 
      this.adsStartDate, 
      this.adsEndDate,});

  MarketPlaceAdCreateRequestModel.fromJson(dynamic json) {
    title = json['title'];
    categoryId = json['categoryId'];
    sellingPrice = json['sellingPrice'];
    description = json['description'];
    stateId = json['stateId'];
    zipCode = json['zipCode'];
    cityName = json['cityName'];
    address = json['address'];
    name = json['name'];
    phone = json['phone'];
    whatsAppNo = json['whatsAppNo'];
    alternatePhone = json['alternatePhone'];
    email = json['email'];
    images = json['images'] != null ? json['images'].cast<String>() : [];
    adsStartDate = json['adsStartDate'];
    adsEndDate = json['adsEndDate'];
  }
  String? title;
  String? categoryId;
  num? sellingPrice;
  String? description;
  num? stateId;
  String? zipCode;
  String? cityName;
  String? address;
  String? name;
  String? phone;
  String? whatsAppNo;
  String? alternatePhone;
  String? email;
  List<String>? images;
  String? adsStartDate;
  String? adsEndDate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = title;
    map['categoryId'] = categoryId;
    map['sellingPrice'] = sellingPrice;
    map['description'] = description;
    map['stateId'] = stateId;
    map['zipCode'] = zipCode;
    map['cityName'] = cityName;
    map['address'] = address;
    map['name'] = name;
    map['phone'] = phone;
    map['whatsAppNo'] = whatsAppNo;
    map['alternatePhone'] = alternatePhone;
    map['email'] = email;
    map['images'] = images;
    map['adsStartDate'] = adsStartDate;
    map['adsEndDate'] = adsEndDate;
    return map;
  }

}