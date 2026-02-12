import 'package:equatable/equatable.dart';

import '../../data/models/get_store_details_response_model.dart';
import 'promotions_entity.dart';

class StoreDetailsEntity extends Equatable {
  final String id;
  final String storeDisplayId;
  final String name;
  final String storeLogo;
  final List<String> storeImages;
  final List<String> categories;
  final String address;
  final bool isOpen;
  final String? email;
  final String? phoneNumber;
  final String closingTime;
  final String operatingHours;
  final List<String> offer;
  final bool isEmiAvailable;
  final String about;
  final List<ContactDetails>? contactDetails;
  final List<String> paymentMethods;
  final List<FinanceMethods> financeMethods;
  final List<String> recentPhotos;
  final List<String> brands;
  final List<ProductCatalog> productCatalogList;
  final StoreSectionEntity termsAndConditions;
  final List<PromotionsEntity> promotions;
  final String storeId;
  final String gstNumber;
  final String websiteLink;
  final SocialMediaLinks socialMedia;
  final int defaultImage;

  const StoreDetailsEntity({
    required this.id,
    required this.storeDisplayId,
    required this.name,
    required this.storeLogo,
    required this.storeImages,
    required this.categories,
    required this.address,
    required this.isOpen,
    required this.email,
    required this.phoneNumber,
    required this.closingTime,
    required this.operatingHours,
    required this.offer,
    required this.isEmiAvailable,
    required this.about,
    required this.contactDetails, // Updated
    required this.paymentMethods,
    required this.financeMethods,
    required this.recentPhotos,
    required this.brands,
    required this.productCatalogList,
    required this.termsAndConditions,
    required this.promotions,
    required this.storeId,
    required this.gstNumber,
    required this.websiteLink,
    required this.socialMedia,
    required this.defaultImage,
  });

  @override
  List<Object?> get props => [
    id,
    storeDisplayId,
    name,
    storeLogo,
    storeImages,
    categories,
    address,
    isOpen,
    email,
    phoneNumber,
    closingTime,
    operatingHours,
    offer,
    isEmiAvailable,
    about,
    contactDetails, // Updated
    paymentMethods,
    financeMethods,
    recentPhotos,
    brands,
    productCatalogList,
    termsAndConditions,
    promotions,
    storeId,
    gstNumber,
    websiteLink,
    socialMedia,
    defaultImage,
  ];
}

class FinanceMethods extends Equatable {
  final String financeName;
  final String financeLogo;

  const FinanceMethods({
    required this.financeName,
    required this.financeLogo,
  });

  @override
  List<Object?> get props => [financeName, financeLogo];
}

class ProductCatalog extends Equatable {
  final String productName;
  final String productId;
  final String productLogo;

  const ProductCatalog({
    required this.productName,
    required this.productId,
    required this.productLogo,
  });

  @override
  List<Object?> get props => [productName, productId, productLogo];
}

class StoreSectionEntity extends Equatable {
  final String title;
  final bool isExpanded;
  final String content;

  const StoreSectionEntity({
    required this.title,
    required this.isExpanded,
    required this.content,
  });

  @override
  List<Object?> get props => [
    title,
    isExpanded,
    content,
  ];
}

class SocialMediaLinks extends Equatable {
  final String? whatsApp;
  final String? instagram;
  final String? facebook;
  final String? direction;

  const SocialMediaLinks({
    this.whatsApp,
    this.instagram,
    this.facebook,
    this.direction,
  });

  @override
  List<Object?> get props => [whatsApp, instagram, facebook, direction];
}