class GetStoreDetailsResponseModel {
  GetStoreDetailsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  GetStoreDetailsResponseModel.fromJson(dynamic json) {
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
    this.storeDisplayId,
    this.storeName,
    this.websiteLink,
    this.storeType,
    this.phoneNumber,
    this.name,
    this.emailId,
    this.shopMobileNumber,
    this.shopWhatsapNumber,
    this.shopEmail,
    this.storeDescription,
    this.state,
    this.cityId,
    this.zipCode,
    this.address,
    this.openOn,
    this.openingTime,
    this.closingTime,
    this.mapUrl,
    this.youtube,
    this.facebook,
    this.instagram,
    this.gst,
    this.panNumber,
    this.isEmi,
    this.paymentModeNames,
    this.storeLogo,
    this.storeTag,
    this.storePhoto,
    this.faydaMxTc,
    this.storeTc,
    this.latitude,
    this.longitude,
    this.isFeatured,
    this.status,
    this.promotions,
    this.productCategoryNames,
    this.financerData,
    this.brandNames,
    this.productPhoto,
    this.subcategoryCappings,
    this.contactDetails, // Added here
    this.defaultImage,
  });

  Data.fromJson(dynamic json) {
    id = json['id'];
    storeDisplayId = json['storeDisplayId'];
    storeName = json['storeName'];
    websiteLink = json['websiteLink'];
    storeType = json['storeType'];
    phoneNumber = json['phoneNumber'];
    name = json['name'];
    emailId = json['emailId'];
    shopMobileNumber = json['shopMobileNumber'];
    shopWhatsapNumber = json['shopWhatsapNumber'];
    shopEmail = json['shopEmail'];
    storeDescription = json['storeDescription'];
    state = json['state'];
    cityId = json['cityId'];
    zipCode = json['zipCode'];
    address = json['address'];
    openOn = json['openOn'] != null ? json['openOn'].cast<num>() : [];
    openingTime = json['openingTime'];
    closingTime = json['closingTime'];
    mapUrl = json['mapUrl'];
    youtube = json['youtube'];
    facebook = json['facebook'];
    instagram = json['instagram'];
    gst = json['gst'];
    panNumber = json['panNumber'];
    isEmi = json['isEmi'];
    paymentModeNames =
    json['paymentModeNames'] != null ? json['paymentModeNames'].cast<
        String>() : [];
    storeLogo = json['storeLogo'];
    storeTag = json['storeTag'];
    storePhoto =
    json['storePhoto'] != null ? json['storePhoto'].cast<String>() : [];
    defaultImage = json['defaultImage'];
    faydaMxTc = json['faydaMxTc'];
    storeTc = json['storeTc'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    isFeatured = json['isFeatured'];
    status = json['status'];
    if (json['promotions'] != null) {
      promotions = [];
      json['promotions'].forEach((v) {
        promotions?.add(Promotions.fromJson(v));
      });
    }
    productCategoryNames =
    json['productCategoryNames'] != null
        ? json['productCategoryNames'].cast<String>()
        : [];
    if (json['financerData'] != null) {
      financerData = [];
      json['financerData'].forEach((v) {
        financerData?.add(FinancerData.fromJson(v));
      });
    }
    brandNames =
    json['brandNames'] != null ? json['brandNames'].cast<String>() : [];
    if (json['productPhoto'] != null) {
      productPhoto = [];
      json['productPhoto'].forEach((v) {
        productPhoto?.add(ProductPhoto.fromJson(v));
      });
    }
    if (json['subcategoryCappings'] != null) {
      subcategoryCappings = [];
      json['subcategoryCappings'].forEach((v) {
        subcategoryCappings?.add(SubcategoryCapping.fromJson(v));
      });
    }
    // Added this block for contactDetails
    if (json['contactDetails'] != null) {
      contactDetails = [];
      json['contactDetails'].forEach((v) {
        contactDetails?.add(ContactDetails.fromJson(v));
      });
    }
  }
  String? id;
  String? storeDisplayId;
  String? storeName;
  String? websiteLink;
  num? storeType;
  String? phoneNumber;
  String? name;
  String? emailId;
  String? shopMobileNumber;
  String? shopWhatsapNumber;
  String? shopEmail;
  String? storeDescription;
  String? state;
  String? cityId;
  String? zipCode;
  String? address;
  List<num>? openOn;
  String? openingTime;
  String? closingTime;
  String? mapUrl;
  String? youtube;
  String? facebook;
  String? instagram;
  String? gst;
  String? panNumber;
  bool? isEmi;
  List<String>? paymentModeNames;
  String? storeLogo;
  String? storeTag;
  List<String>? storePhoto;
  String? faydaMxTc;
  String? storeTc;
  dynamic latitude;
  dynamic longitude;
  bool? isFeatured;
  String? status;
  List<Promotions>? promotions;
  List<String>? productCategoryNames;
  List<FinancerData>? financerData;
  List<String>? brandNames;
  List<ProductPhoto>? productPhoto;
  List<SubcategoryCapping>? subcategoryCappings;
  List<ContactDetails>? contactDetails; // Added here
  int? defaultImage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['storeDisplayId'] = storeDisplayId;
    map['storeName'] = storeName;
    map['websiteLink'] = websiteLink;
    map['storeType'] = storeType;
    map['phoneNumber'] = phoneNumber;
    map['name'] = name;
    map['emailId'] = emailId;
    map['shopMobileNumber'] = shopMobileNumber;
    map['shopWhatsapNumber'] = shopWhatsapNumber;
    map['shopEmail'] = shopEmail;
    map['storeDescription'] = storeDescription;
    map['state'] = state;
    map['cityId'] = cityId;
    map['zipCode'] = zipCode;
    map['address'] = address;
    map['openOn'] = openOn;
    map['openingTime'] = openingTime;
    map['closingTime'] = closingTime;
    map['mapUrl'] = mapUrl;
    map['youtube'] = youtube;
    map['facebook'] = facebook;
    map['instagram'] = instagram;
    map['gst'] = gst;
    map['panNumber'] = panNumber;
    map['isEmi'] = isEmi;
    map['paymentModeNames'] = paymentModeNames;
    map['storeLogo'] = storeLogo;
    map['storeTag'] = storeTag;
    map['storePhoto'] = storePhoto;
    map['faydaMxTc'] = faydaMxTc;
    map['storeTc'] = storeTc;
    map['latitude'] = latitude;
    map['longitude'] = longitude;
    map['isFeatured'] = isFeatured;
    map['status'] = status;
    map['defaultImage'] = defaultImage;
    if (promotions != null) {
      map['promotions'] = promotions?.map((v) => v.toJson()).toList();
    }
    map['productCategoryNames'] = productCategoryNames;
    if (financerData != null) {
      map['financerData'] = financerData?.map((v) => v.toJson()).toList();
    }
    map['brandNames'] = brandNames;
    if (productPhoto != null) {
      map['productPhoto'] = productPhoto?.map((v) => v.toJson()).toList();
    }
    if (subcategoryCappings != null) {
      map['subcategoryCappings'] =
          subcategoryCappings?.map((v) => v.toJson()).toList();
    }
    // Added this block for contactDetails
    if (contactDetails != null) {
      map['contactDetails'] = contactDetails?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

// New class for ContactDetails
class ContactDetails {
  ContactDetails({
    this.type,
    this.phoneNumber,
  });

  ContactDetails.fromJson(dynamic json) {
    type = json['type'];
    phoneNumber = json['phoneNumber']?.toString();
  }
  String? type;
  String? phoneNumber;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['type'] = type;
    map['phoneNumber'] = phoneNumber;
    return map;
  }
}


class ProductPhoto {
  ProductPhoto({
    this.url,
    this.label,
  });

  ProductPhoto.fromJson(dynamic json) {
    url = json['url'];
    label = json['label'];
  }
  String? url;
  String? label;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['url'] = url;
    map['label'] = label;
    return map;
  }
}

class FinancerData {
  FinancerData({
    this.name,
    this.image,
  });

  FinancerData.fromJson(dynamic json) {
    name = json['name'];
    image = json['image'];
  }
  String? name;
  dynamic image;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['image'] = image;
    return map;
  }
}

class Promotions {
  Promotions({
    this.id,
    this.uniqueId,
    this.name,
    this.description,
    this.endDate,
    this.type,
    this.extraFaydaCoins,
    this.storeId,
    this.mrpValue,
    this.offerPriceValue,
    this.soldOut,
    this.cashbackValue,
    this.cashbackType,
    this.finalPrice,
    this.productImages,
    this.discountPercentage,
    this.isFavorite,
  });

  Promotions.fromJson(dynamic json) {
    id = json['id'];
    uniqueId = json['uniqueId'];
    name = json['name'];
    description = json['description'];
    endDate = json['endDate'];
    type = json['type'];
    extraFaydaCoins = json['extraFaydaCoins'];
    storeId = json['storeId'];
    mrpValue = json['mrpValue'];
    offerPriceValue = json['offerPriceValue'];
    soldOut = json['soldOut'];
    cashbackValue = json['cashbackValue'];
    cashbackType = json['cashbackType'];
    finalPrice = json['finalPrice'];
    productImages =
    json['productImages'] != null ? json['productImages'].cast<String>() : [];
    discountPercentage = json['discountPercentage'];
    isFavorite = json['isFavorite'];
  }
  String? id;
  String? uniqueId;
  String? name;
  String? description;
  String? endDate;
  String? type;
  num? extraFaydaCoins;
  String? storeId;
  num? mrpValue;
  num? offerPriceValue;
  bool? soldOut;
  num? cashbackValue;
  String? cashbackType;
  num? finalPrice;
  List<String>? productImages;
  num? discountPercentage;
  bool? isFavorite;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['uniqueId'] = uniqueId;
    map['name'] = name;
    map['description'] = description;
    map['endDate'] = endDate;
    map['type'] = type;
    map['extraFaydaCoins'] = extraFaydaCoins;
    map['storeId'] = storeId;
    map['mrpValue'] = mrpValue;
    map['offerPriceValue'] = offerPriceValue;

    map['soldOut'] = soldOut;
    map['cashbackValue'] = cashbackValue;
    map['cashbackType'] = cashbackType;
    map['finalPrice'] = finalPrice;
    map['productImages'] = productImages;
    map['discountPercentage'] = discountPercentage;
    map['isFavorite'] = isFavorite;
    return map;
  }
}

class SubcategoryCapping {
  SubcategoryCapping({
    this.id,
    this.categoryMasterId,
    this.categoryName,
    this.subCategoryMasterId,
    this.subCategoryName,
    this.minRevenueMultiple,
    this.maxGiftVouchers,
  });

  SubcategoryCapping.fromJson(dynamic json) {
    id = json['id'];
    categoryMasterId = json['categoryMasterId'];
    categoryName = json['categoryName'];
    subCategoryMasterId = json['subCategoryMasterId'];
    subCategoryName = json['subCategoryName'];
    minRevenueMultiple = json['minRevenueMultiple'];
    maxGiftVouchers = json['maxGiftVouchers'];
  }
  String? id;
  String? categoryMasterId;
  String? categoryName;
  String? subCategoryMasterId;
  String? subCategoryName;
  String? minRevenueMultiple;
  String? maxGiftVouchers;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['categoryMasterId'] = categoryMasterId;
    map['categoryName'] = categoryName;
    map['subCategoryMasterId'] = subCategoryMasterId;
    map['subCategoryName'] = subCategoryName;
    map['minRevenueMultiple'] = minRevenueMultiple;
    map['maxGiftVouchers'] = maxGiftVouchers;
    return map;
  }
}