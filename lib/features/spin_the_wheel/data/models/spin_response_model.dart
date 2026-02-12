class SpinResponseModel {
  SpinResponseModel({
    this.success,
    this.message,
    this.data,
    this.timestamp,});

  SpinResponseModel.fromJson(dynamic json) {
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
    this.id,
    this.wheelItems,
    this.uniqueId,
    this.status,
    this.questions,
    this.totalBudget,
    this.usedBudget,
  });

  Data.fromJson(dynamic json) {
    id = json['id'];
    if (json['wheelItems'] != null) {
      wheelItems = [];
      json['wheelItems'].forEach((v) {
        wheelItems?.add(WheelItems.fromJson(v));
      });
    }
    uniqueId = json['uniqueId'];
    status = json['status'];
    if (json['questions'] != null) {
      questions = [];
      json['questions'].forEach((v) {
        questions?.add(Questions.fromJson(v));
      });
    }
    totalBudget = json['totalBudget'];
    usedBudget = json['usedBudget'];
  }
  String? id;
  List<WheelItems>? wheelItems;
  String? uniqueId;
  String? status;
  List<Questions>? questions;
  num? totalBudget;
  num? usedBudget;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    if (wheelItems != null) {
      map['wheelItems'] = wheelItems?.map((v) => v.toJson()).toList();
    }
    map['uniqueId'] = uniqueId;
    map['status'] = status;
    if (questions != null) {
      map['questions'] = questions?.map((v) => v.toJson()).toList();
    }
    map['totalBudget'] = totalBudget;
    map['usedBudget'] = usedBudget;
    return map;
  }

}


class WheelItems {
  WheelItems({
    this.value,
    this.sortOrder,});

  WheelItems.fromJson(dynamic json) {
    value = json['value'];
    sortOrder = json['sortOrder'];
  }
  num? value;
  num? sortOrder;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['value'] = value;
    map['sortOrder'] = sortOrder;
    return map;
  }

}

class Questions {
  Questions({
    this.id,
    this.questionText,
    this.options,
    this.correctAnswer,
    this.hint,}); // Added hint field

  Questions.fromJson(dynamic json) {
    id = json['id'];
    questionText = json['questionText'];
    options = json['options'] != null ? json['options'].cast<String>() : [];
    correctAnswer = json['correctAnswer'];
    hint = json['hint']; // Parse hint field
  }
  String? id;
  String? questionText;
  List<String>? options;
  String? correctAnswer;
  String? hint; // Declare hint field

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['questionText'] = questionText;
    map['options'] = options;
    map['correctAnswer'] = correctAnswer;
    map['hint'] = hint; // Include hint in toJson
    return map;
  }

}