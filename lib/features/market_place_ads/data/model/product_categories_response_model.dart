class ProductCategoriesResponseModel {
  ProductCategoriesResponseModel({
    this.success,
    this.message,
    this.data,});

  ProductCategoriesResponseModel.fromJson(dynamic json) {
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
  List<Item>? item;
  Data({this.item,});
  Data.fromJson(dynamic json) {
    if (json['items'] != null) {
      item = [];
      json['items'].forEach((v) {
        item?.add(Item.fromJson(v));
      });
    }
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (item != null) {
      map['items'] = item?.map((v) => v.toJson()).toList();
      }
    return map;
  }

}

class Item {
  Item({
      this.id, 
      this.name, 
      this.label, 
      this.description, 
      this.logo, 
      this.isActive, 
      this.subCategories,});

  Item.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    label = json['label'];
    description = json['description'];
    logo = json['logo'];
    isActive = json['is_active'];
    if (json['subCategories'] != null) {
      subCategories = [];
      json['subCategories'].forEach((v) {
        subCategories?.add(SubCategories.fromJson(v));
      });
    }
  }
  String? id;
  String? name;
  String? label;
  String? description;
  String? logo;
  int? isActive;
  List<SubCategories>? subCategories;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['label'] = label;
    map['description'] = description;
    map['logo'] = logo;
    map['is_active'] = isActive;
    if (subCategories != null) {
      map['subCategories'] = subCategories?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class SubCategories {
  SubCategories({
      this.id, 
      this.name,});

  SubCategories.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }
  String? id;
  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    return map;
  }

}