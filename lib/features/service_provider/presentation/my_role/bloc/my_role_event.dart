part of 'my_role_bloc.dart';

abstract class MyRoleEvent extends Equatable {}

class FormUpdateEvent extends MyRoleEvent {
  final String? serviceCategory;
  final List<String>? preferableWorkArea;
  final String? charges;
  final String? experience;
  final String? description;
  final String? mobileNumber;
  final String? alternateMobileNumber;
  final String? whatsAppNumber;
  final String? emailId;
  final String? startTime;
  final String? endTime;
  final String? instagramUrl;
  final String? facebookUrl;
  final String? youtubeUrl;
  final String? aadhaarNumber;
  final String? fullName;
  final String? categoryId;
  final String? aadhaarUrl;
  final List<String>? storeImages;
  final List<String>? testimonial;
  final String? profileImage;

  FormUpdateEvent({
    this.serviceCategory,
    this.preferableWorkArea,
    this.experience,
    this.charges,
    this.description,
    this.mobileNumber,
    this.alternateMobileNumber,
    this.whatsAppNumber,
    this.emailId,
    this.startTime,
    this.endTime,
    this.instagramUrl,
    this.facebookUrl,
    this.youtubeUrl,
    this.aadhaarNumber,
    this.fullName,
    this.categoryId,
    this.aadhaarUrl,
    this.storeImages,
    this.testimonial,
    this.profileImage,
  });

  @override
  List<Object?> get props => [
    serviceCategory,
    preferableWorkArea,
    experience,
    charges,
    description,
    mobileNumber,
    alternateMobileNumber,
    whatsAppNumber,
    emailId,
    startTime,
    endTime,
    instagramUrl,
    facebookUrl,
    youtubeUrl,
    aadhaarNumber,
    fullName,
    categoryId,
    aadhaarUrl,
    storeImages,
    testimonial,
    profileImage,
  ];
}

class ToggleDaysEvent extends MyRoleEvent {
  final String? day;
  final bool? isSelected;

  ToggleDaysEvent({this.day, this.isSelected});

  @override
  List<Object?> get props => [day, isSelected];
}

class FetchServiceCategory extends MyRoleEvent {
  @override
  List<Object?> get props => [];
}

class FetchMyRoleDataEvent extends MyRoleEvent {
  final SpList? spList;

  FetchMyRoleDataEvent({this.spList});
  @override
  List<Object?> get props => [spList];
}

class AddWorkArea extends MyRoleEvent {
  final List<String>? workArea;

  AddWorkArea({this.workArea});

  @override
  List<Object?> get props => [workArea];
}

class CreateServiceProviderEvent extends MyRoleEvent {
  final MyRoleRequestModel? request;

  CreateServiceProviderEvent({this.request});

  @override
  List<Object?> get props => [request];
}

class FetchPreferableWorkArea extends MyRoleEvent{
  @override
  List<Object?> get props => [];

}

class GetDataFromSecureStorage extends MyRoleEvent{
  @override
  List<Object?> get props => [];
}

class AddWorkImage extends MyRoleEvent{
  final String? images;
  AddWorkImage(this.images);

  @override
  List<Object?> get props => [images];
}

class AddTestimonialImage extends MyRoleEvent{
  final String? images;
  AddTestimonialImage(this.images);

  @override
  List<Object?> get props => [images];
}

class ResetForm extends MyRoleEvent{
  @override
  List<Object?> get props => [];
}