import '../../domain/entities/classified_ad.dart';

class ClassifiedAdModel extends ClassifiedAd {
  const ClassifiedAdModel({
    required super.title,
    required super.adIcon,
    required super.company,
    required super.state, required super.zipCode, required super.mobileNumber, required super.email, super.experience,
    super.jobType,
    super.monthlyIncome,
    super.about,
    super.city,
    super.address,
    super.alternateMobile,
    super.whatsappNumber,
    super.startDate,
    super.endDate,
  });

  // Factory to create a model from an entity
  factory ClassifiedAdModel.fromEntity(ClassifiedAd entity) => ClassifiedAdModel(
      title: entity.title,
      adIcon: entity.adIcon,
      company: entity.company,
      experience: entity.experience,
      jobType: entity.jobType,
      monthlyIncome: entity.monthlyIncome,
      about: entity.about,
      state: entity.state,
      zipCode: entity.zipCode,
      city: entity.city,
      address: entity.address,
      mobileNumber: entity.mobileNumber,
      alternateMobile: entity.alternateMobile,
      whatsappNumber: entity.whatsappNumber,
      email: entity.email,
      startDate: entity.startDate,
      endDate: entity.endDate,
    );

  Map<String, dynamic> toJson() => {
      'title': title,
      'adIcon': adIcon,
      'company': company,
      'experience': experience,
      'jobType': jobType,
      'monthlyIncome': monthlyIncome,
      'about': about,
      'state': state,
      'zipCode': zipCode,
      'city': city,
      'address': address,
      'mobileNumber': mobileNumber,
      'alternateMobile': alternateMobile,
      'whatsappNumber': whatsappNumber,
      'email': email,
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
    };
}
