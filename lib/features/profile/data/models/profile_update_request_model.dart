class ProfileUpdateRequestModel {
  ProfileUpdateRequestModel({
      this.title,
      this.firstName,
      this.lastName,
      this.occupation, 
      this.gender, 
      this.profilePicture, 
      this.cityId, 
      this.newUser, 
      this.dateOfBirth, 
      this.dateOfAnniversary, 
      this.email,
      this.zipCode,
      this.fcmToken,
      this.address,
      this.addressTwo,
      this.pan,
    });

  ProfileUpdateRequestModel.fromJson(dynamic json) {
    title = json['title'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    occupation = json['occupation'];
    gender = json['gender'];
    profilePicture = json['profilePicture'];
    cityId = json['cityId'];
    newUser = json['newUser'];
    dateOfBirth = json['dateOfBirth'];
    dateOfAnniversary = json['dateOfAnniversary'];
    email = json['email'];
    zipCode = json['zipCode'];
    fcmToken = json['fcmToken'];
    address = json['address'];
    addressTwo = json['address2'];
    pan = json['pan'];
  }

  String? title;
  String? firstName;
  String? lastName;
  String? occupation;
  String? gender;
  String? profilePicture;
  String? cityId;
  bool? newUser;
  String? dateOfBirth;
  String? dateOfAnniversary;
  String? email;
  String? zipCode;
  String? fcmToken;
  String? address;
  String? addressTwo;
  String? pan;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = title;
    map['firstName'] = firstName;
    map['lastName'] = lastName;
    map['occupation'] = occupation;
    map['gender'] = gender;
    map['profilePicture'] = profilePicture;
    map['cityId'] = cityId;
    map['newUser'] = newUser;
    map['dateOfBirth'] = dateOfBirth;
    map['dateOfAnniversary'] = dateOfAnniversary;
    map['email'] = email;
    map['zipCode'] = zipCode;
    map['fcmToken'] = fcmToken;
    map['address'] = address;
    map['address2'] = addressTwo;
    map['pan'] = pan;
    map.removeWhere((key, value) => value == null);
    return map;
  }

}