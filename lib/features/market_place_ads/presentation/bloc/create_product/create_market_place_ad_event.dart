part of 'create_market_place_ad_bloc.dart';

abstract class CreateMarketPlaceAdEvent extends Equatable {
  const CreateMarketPlaceAdEvent();

  @override
  List<Object?> get props => [];
}

class TitleChanged extends CreateMarketPlaceAdEvent {
  const TitleChanged(this.title);
  final String title;

  @override
  List<Object> get props => [title];
}

class CategoryChanged extends CreateMarketPlaceAdEvent {
  const CategoryChanged(this.category);
  final ServiceCategory category;

  @override
  List<Object> get props => [category];
}

class LoadPreData extends CreateMarketPlaceAdEvent {
  const LoadPreData(this.serviceCategoriesList);
  final List<ServiceCategory> serviceCategoriesList;
}

class SellingPriceChanged extends CreateMarketPlaceAdEvent {
  const SellingPriceChanged(this.sellingPrice);
  final String sellingPrice;

  @override
  List<Object> get props => [sellingPrice];
}

class AboutChanged extends CreateMarketPlaceAdEvent {
  const AboutChanged(this.about);
  final String about;

  @override
  List<Object> get props => [about];
}

class StateChanged extends CreateMarketPlaceAdEvent {
  const StateChanged(this.state);
  final String state;

  @override
  List<Object> get props => [state];
}

class ZipCodeChanged extends CreateMarketPlaceAdEvent {
  const ZipCodeChanged(this.zipCode);
  final String zipCode;

  @override
  List<Object> get props => [zipCode];
}

class CityChanged extends CreateMarketPlaceAdEvent {
  const CityChanged(this.city);
  final String city;

  @override
  List<Object> get props => [city];
}

class AddressChanged extends CreateMarketPlaceAdEvent {
  const AddressChanged(this.address);
  final String address;

  @override
  List<Object> get props => [address];
}

class MobileNumberChanged extends CreateMarketPlaceAdEvent {
  const MobileNumberChanged(this.mobileNumber);
  final String mobileNumber;

  @override
  List<Object> get props => [mobileNumber];
}

class AlternateMobileChanged extends CreateMarketPlaceAdEvent {
  const AlternateMobileChanged(this.alternateMobile);
  final String alternateMobile;

  @override
  List<Object> get props => [alternateMobile];
}

class WhatsappNumberChanged extends CreateMarketPlaceAdEvent {
  const WhatsappNumberChanged(this.whatsappNumber);
  final String whatsappNumber;

  @override
  List<Object> get props => [whatsappNumber];
}

class EmailChanged extends CreateMarketPlaceAdEvent {
  const EmailChanged(this.email);
  final String email;

  @override
  List<Object> get props => [email];
}

class StartDateChanged extends CreateMarketPlaceAdEvent {
  const StartDateChanged(this.startDate);
  final DateTime startDate;

  @override
  List<Object> get props => [startDate];
}

class EndDateChanged extends CreateMarketPlaceAdEvent {
  const EndDateChanged(this.endDate);
  final DateTime endDate;

  @override
  List<Object> get props => [endDate];
}

class FormSubmitted extends CreateMarketPlaceAdEvent {}

class AddProductImage extends CreateMarketPlaceAdEvent{
  final String productImages;

  const AddProductImage(this.productImages);

  @override
  List<Object> get props => [productImages];
}

class ResetForm extends CreateMarketPlaceAdEvent {}