class MarkerPlaceAd {
  final String productId;
  final String uniqueId;
  final String status;
  final String phoneNumber;
  final String alternatePhoneNumber;
  final String whatsappNumber;
  final String sellingPrice;
  final String title;
  final String logo;
  final String address;
  final String description;
  final List<String> productImages;
  final String zipCode;
  final String categoryName;
  final String? categoryId;
  final DateTime adsStartDate;
  final DateTime adsEndDate;

  MarkerPlaceAd({
    required this.productId,
    required this.uniqueId,
    required this.status,
    required this.phoneNumber,
    required this.alternatePhoneNumber,
    required this.whatsappNumber,
    required this.sellingPrice,
    required this.title,
    required this.logo,
    required this.address,
    required this.description,
    required this.productImages,
    required this.adsStartDate,
    required this.adsEndDate,
    required this.zipCode,
    required this.categoryName,
    this.categoryId,
  });
}