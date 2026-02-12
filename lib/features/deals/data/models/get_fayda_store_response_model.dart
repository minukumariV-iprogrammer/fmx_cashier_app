class GetFaydaStoreResponseModel {
  GetFaydaStoreResponseModel({
    this.success,
    this.message,
    this.data,
    this.timestamp,
  });

  GetFaydaStoreResponseModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? ResponseData.fromJson(json['data']) : null;
    timestamp = json['timestamp'];
  }
  bool? success;
  String? message;
  ResponseData? data;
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

class ResponseData {
  ResponseData({
    this.rows,
    this.total,
  });

  ResponseData.fromJson(dynamic json) {
    if (json['rows'] != null) {
      rows = [];
      json['rows'].forEach((v) {
        rows?.add(Data.fromJson(v));
      });
    }
    total = json['total'];
  }
  List<Data>? rows;
  int? total;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (rows != null) {
      map['rows'] = rows?.map((v) => v.toJson()).toList();
    }
    map['total'] = total;
    return map;
  }
}

class Data {
  Data({
    this.id,
    this.storeDisplayId,
    this.merchantId,
    this.storeName,
    this.address,
    this.openOn,
    this.openingTime,
    this.closingTime,
    this.storeLogo,
    this.promotions,
    this.createdAt,
    this.productCategoryNames,
    this.productCategoryData,
    this.storePhoto,
    this.defaultImage,
  });

  Data.fromJson(dynamic json) {
    id = json['id'];
    storeDisplayId = json['storeDisplayId'];
    merchantId = json['beneficiaryDetailId'];
    storeName = json['storeName'];
    address = json['address'];
    openOn = json['openOn'] != null ? json['openOn'].cast<int>() : [];
    openingTime = json['openingTime'];
    closingTime = json['closingTime'];
    storeLogo = json['storeLogo'];
    if (json['promotions'] != null) {
      promotions = [];
      json['promotions'].forEach((v) {
        promotions?.add(Promotions.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    productCategoryNames = json['productCategoryNames'] != null
        ? json['productCategoryNames'].cast<String>()
        : [];
    if (json['productCategoryData'] != null) {
      productCategoryData = [];
      json['productCategoryData'].forEach((v) {
        productCategoryData?.add(ProductCategoryData.fromJson(v));
      });
    }
    storePhoto = json['storePhoto'] != null ? json['storePhoto'].cast<String>() : [];
    defaultImage = json['defaultImage'];
  }
  String? id;
  String? storeDisplayId;
  String? merchantId;
  String? storeName;
  String? address;
  List<int>? openOn;
  String? openingTime;
  String? closingTime;
  String? storeLogo;
  List<Promotions>? promotions;
  String? createdAt;
  List<String>? productCategoryNames;
  List<ProductCategoryData>? productCategoryData;
  List<String>? storePhoto;
  int? defaultImage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['storeDisplayId'] = storeDisplayId;
    map['beneficiaryDetailId'] = merchantId;
    map['storeName'] = storeName;
    map['address'] = address;
    map['openOn'] = openOn;
    map['openingTime'] = openingTime;
    map['closingTime'] = closingTime;
    map['storeLogo'] = storeLogo;
    if (promotions != null) {
      map['promotions'] = promotions?.map((v) => v.toJson()).toList();
    }
    map['createdAt'] = createdAt;
    map['productCategoryNames'] = productCategoryNames;
    if (productCategoryData != null) {
      map['productCategoryData'] =
          productCategoryData?.map((v) => v.toJson()).toList();
    }
    map['storePhoto'] = storePhoto;
    map['defaultImage'] = defaultImage;
    return map;
  }
}

class ProductCategoryData {
  ProductCategoryData({
    this.categoryId,
    this.categoryName,
    this.categoryLogo,
    this.subcategory,
  });

  ProductCategoryData.fromJson(dynamic json) {
    categoryId = json['category_id'];
    categoryName = json['category_name'];
    categoryLogo = json['category_logo'];
    if (json['subcategory'] != null) {
      subcategory = [];
      json['subcategory'].forEach((v) {
        subcategory?.add(Subcategory.fromJson(v));
      });
    }
  }
  dynamic categoryId;
  String? categoryName;
  String? categoryLogo;
  List<Subcategory>? subcategory;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['category_id'] = categoryId;
    map['category_name'] = categoryName;
    map['category_logo'] = categoryLogo;
    if (subcategory != null) {
      map['subcategory'] = subcategory?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Subcategory {
  Subcategory({
    this.id,
    this.subcategoryName,
  });

  Subcategory.fromJson(dynamic json) {
    id = json['id'];
    subcategoryName = json['subcategory_name'];
  }
  dynamic id;
  String? subcategoryName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['subcategory_name'] = subcategoryName;
    return map;
  }
}

class Promotions {
  Promotions({
      this.id,});

  Promotions.fromJson(dynamic json) {
    id = json['id'];
  }
  String? id;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    return map;
  }

}