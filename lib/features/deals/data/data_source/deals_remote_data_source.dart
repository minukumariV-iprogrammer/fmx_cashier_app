import 'package:intl/intl.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/network/handle_api_call.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/entities/fayda_store_entity.dart';
import '../../domain/entities/promotions_details_entity.dart';
import '../../domain/entities/promotions_entity.dart';
import '../../domain/entities/store_details_entity.dart';
import '../../domain/entities/store_entity.dart';
import '../models/add_favorite_request_model.dart';
import '../models/get_fayda_store_request.dart';
import '../models/get_store_with_promotions_request_model.dart';

abstract class DealRemoteDataSource {
  Future<List<StoreEntity>> getStoreWithPromotions(String moduleName,String categoryId,num pageNumber,String? searchValue);
  Future<StoreDetailsEntity> getStoreDetails(String storeId);
  Future<List<PromotionsEntity>> getAllPromotions(String moduleName,String dealType,String categoryId,num pageNumber,String? searchValue,bool? isFavorite, String? sortBy);
  Future<PromotionsDetailsEntity> getPromotionDetails(String storeId,String promotionId);
  Future<String> addRemoveFavorite(String promotionId,bool isFavorite);
  Future<List<FaydaStoreEntity>> getFaydaStores(String categoryId,num pageNumber,String? searchValue,String? from);
}

class DealRemoteDataSourceImpl implements DealRemoteDataSource {
  final ApiService _apiService;

  DealRemoteDataSourceImpl(this._apiService);

  /// Converts time string to format without minutes (e.g., "11:30 PM" -> "11 PM")
  String _formatTimeWithoutMinutes(String? timeString) {
    if (timeString == null || timeString.isEmpty) return 'N/A';
    
    try {
      // Try parsing with minutes first (h:mm a)
      try {
        final timeFormatWithMinutes = DateFormat('h:mm a');
        final parsedTime = timeFormatWithMinutes.parse(timeString);
        final formatWithoutMinutes = DateFormat('h a');
        return formatWithoutMinutes.format(parsedTime);
      } catch (e) {
        // If that fails, try without minutes (h a)
        final timeFormatWithoutMinutes = DateFormat('h a');
        final parsedTime = timeFormatWithoutMinutes.parse(timeString);
        final formatWithoutMinutes = DateFormat('h a');
        return formatWithoutMinutes.format(parsedTime);
      }
    } catch (e) {
      // If parsing fails, return original string
      return timeString;
    }
  }

  @override
  Future<List<PromotionsEntity>> getAllPromotions(String moduleName, String dealType, String categoryId, num pageNumber,String? searchValue,bool? isFavorite, String? sortBy) async {
    final requestModel = GetStoreWithPromotionsRequestModel(
      categoryIds: categoryId == "all_id" ? [] : [int.parse(categoryId.toString())],
      groupBy: moduleName,
      limit: 10,
      type: (isFavorite?? false) ? null : searchValue == null ? dealType.toLowerCase() == 'all-deal' ? [Constant.hotDeals,Constant.shopNow,Constant.newArrivals] : [dealType.toLowerCase()] : null,
      page: int.parse(pageNumber.toString()),
      search: searchValue,
      isFavorite: isFavorite,
      sortBy: sortBy
    );
    final responseModel = await handleApiCall(_apiService.getPromotionsList(requestModel));
    if(responseModel.success == true) {
      final promotionList = <PromotionsEntity>[];
      for (var result in responseModel.data!.result!) {
        final promotionsEntity = PromotionsEntity(
                id: result.id ?? "",
                storeName: result.store?.storeName ?? "",
                productName: result.name ?? "",
                mrpPrice: (result.mrpValue ?? 0).toString(),
                discountedPrice: (result.offerPriceValue ?? 0).toString(),
                finalPrice: (result.finalPrice ?? 0).toString(),
                cashback: (result.cashbackValue ?? 0).toString(),
                cashBackType: result.cashbackType ?? "",
                discountPercent: (result.discountPercentage ?? 0).toString(),
                badge: result.type ?? "",
                validUntil: LocalDateUtils.convertUtcToLocal(DateTime.parse(result.endDate ?? DateTime.now.toString())).toString(),
                image: result.productImages ?? [],
                isFavorite: result.isFavorite ?? false,
                isCoupon: false,
                soldOut: result.soldOut ?? false
              );
        promotionList.add(promotionsEntity);
      }
      return promotionList;
    }else{
      return [];
    }
  }

  @override
  Future<PromotionsDetailsEntity> getPromotionDetails(String storeId, String promotionId) async {
    final responseModel = await handleApiCall(_apiService.getPromotionsDetails(promotionId));
    if(responseModel.success == true) {
      final originalPriceNum = double.tryParse((responseModel.data?.mrpValue ?? 0).toString() ?? '0') ?? 0.0;
      final discountedPriceNum = double.tryParse((responseModel.data?.offerPriceValue ?? 0).toString() ?? '0') ?? 0.0;
      return PromotionsDetailsEntity(
        promotionId: responseModel.data?.id ?? "",
        dealId: responseModel.data?.uniqueId ?? "",
        imageUrls: responseModel.data?.productImages ?? [],
        dealType: responseModel.data?.type ?? "",
        expiryDate: responseModel.data?.endDate ?? "",
        storeName: responseModel.data?.store?.storeName ?? "",
        storeLogo: responseModel.data?.store?.storeLogo ?? "",
        storeId: responseModel.data?.store?.id ?? "",
        categoryName: responseModel.data?.category?.name ?? "",
        productName: responseModel.data?.name ?? "",
        discountedPrice: discountedPriceNum.toString(),
        originalPrice: originalPriceNum.toString(),
        cashBack: (responseModel.data?.cashbackValue ?? 0).toString(),
        cashBackType: responseModel.data?.cashbackType ?? "",
        discountPercentage: (responseModel.data?.discountPercentage ?? 0).toString(),
        finalPrice: (responseModel.data?.finalPrice ?? 0).toString(),
        isFavorite: responseModel.data?.isFavorite ?? false,
        soldOut: responseModel.data?.soldOut ?? false,
        validUntil: LocalDateUtils.convertUtcToLocal(DateTime.parse(responseModel.data?.endDate ?? DateTime.now.toString())).toString(),
        sections: [
          DealSectionEntity(
            title: 'Product Details',
            description: responseModel.data?.description ?? '',
            isExpanded: true,
            content: "",
          ),
          DealSectionEntity(
            title: 'Terms & Conditions',
            description: '',
            isExpanded: false,
            content: responseModel.data?.tncFileUrl ?? '',
          ),
          DealSectionEntity(
            title: 'How to Redeem',
            description: '',
            isExpanded: false,
            content: responseModel.data?.howToRedeemterms ?? ""
          ),
        ],
      );
    }else{
      throw const ServerFailure();
    }
  }

  @override
  Future<StoreDetailsEntity> getStoreDetails(String storeId) async {
    final responseModel = await handleApiCall(_apiService.getStoreDetails(storeId));
    if(responseModel.success == true) {

      bool checkIfOpen() {
        if (responseModel.data?.openOn == null || responseModel.data?.openingTime == null || responseModel.data?.closingTime == null) {
          return false;
        }

        final now = DateTime.now();
        if (!responseModel.data!.openOn!.contains(now.weekday)) {
          return false;
        }

        try {
          // Try parsing with minutes first (h:mm a), then without (h a)
          DateTime parsedOpenTime;
          DateTime parsedCloseTime;
          
          try {
            final timeFormatWithMinutes = DateFormat('h:mm a');
            parsedOpenTime = timeFormatWithMinutes.parse(responseModel.data!.openingTime!);
            parsedCloseTime = timeFormatWithMinutes.parse(responseModel.data!.closingTime!);
          } catch (e) {
            final timeFormatWithoutMinutes = DateFormat('h a');
            parsedOpenTime = timeFormatWithoutMinutes.parse(responseModel.data!.openingTime!);
            parsedCloseTime = timeFormatWithoutMinutes.parse(responseModel.data!.closingTime!);
          }
          
          // Create DateTime objects for today with the parsed times (set minutes to 0)
          final openTime = DateTime(now.year, now.month, now.day, parsedOpenTime.hour, 0);
          final closeTime = DateTime(now.year, now.month, now.day, parsedCloseTime.hour, 0);
          
          // Check if current time is between opening and closing times
          // Store is open if: now >= openTime AND now < closeTime
          return (now.isAfter(openTime) || now.isAtSameMomentAs(openTime)) && now.isBefore(closeTime);

        } catch (e) {
          return false;
        }
      }
      String formatOperatingHours() {
        if (responseModel.data?.openingTime == null ||
            responseModel.data?.closingTime == null ||
            responseModel.data?.openOn == null ||
            responseModel.data!.openOn!.isEmpty) {
          return 'N/A';
        }

        String formatDayRanges(List<num> days) {
          const dayMap = {
            1: 'Sun',
            2: 'Mon',
            3: 'Tue',
            4: 'Wed',
            5: 'Thu',
            6: 'Fri',
            7: 'Sat',
          };

          if (days.isEmpty) return '';

          final sortedDays = List<int>.from(days)..sort();
          final ranges = <String>[];

          var startRange = sortedDays.first;
          var endRange = sortedDays.first;

          for (var i = 1; i < sortedDays.length; i++) {
            if (sortedDays[i] == endRange + 1) {
              endRange = sortedDays[i];
            } else {
              if (startRange == endRange) {
                ranges.add(dayMap[startRange]!);
              } else {
                ranges.add('${dayMap[startRange]!}-${dayMap[endRange]!}');
              }
              startRange = sortedDays[i];
              endRange = sortedDays[i];
            }
          }

          if (startRange == endRange) {
            ranges.add(dayMap[startRange]!);
          } else {
            ranges.add('${dayMap[startRange]!}-${dayMap[endRange]!}');
          }

          return ranges.join(', ');
        }

        final daysString = formatDayRanges(responseModel.data!.openOn!);
        final openingTime = _formatTimeWithoutMinutes(responseModel.data?.openingTime);
        final closingTime = _formatTimeWithoutMinutes(responseModel.data?.closingTime);

        return '$daysString | $openingTime - $closingTime';
      }

      return StoreDetailsEntity(
        id: responseModel.data?.id ?? '',
        storeId: responseModel.data?.id ?? '',
        storeDisplayId: responseModel.data?.storeDisplayId ?? '',
        name: responseModel.data?.storeName ?? 'Unnamed Store',
        storeLogo: responseModel.data?.storeLogo ?? '',
        storeImages: responseModel.data?.storePhoto ?? [],
        categories: responseModel.data?.productCategoryNames ?? [],
        address: responseModel.data?.address ?? 'No address provided',
        isOpen: checkIfOpen(),
        closingTime: _formatTimeWithoutMinutes(responseModel.data?.closingTime),
        operatingHours: formatOperatingHours(),
        offer: responseModel.data?.subcategoryCappings
            ?.map((capping) =>
        'Shop ${capping.subCategoryName?.capitalize() ?? 'N/A'} for ₹${capping.minRevenueMultiple ?? 'N/A'} and get an assured gift vouchers')
            .toList() ?? // Convert the result to a List
            [],
        isEmiAvailable: responseModel.data?.isEmi ?? false,
        about: responseModel.data?.storeDescription ?? '',
        contactDetails: responseModel.data?.contactDetails,
        email: responseModel.data?.shopEmail ?? "",
        websiteLink: responseModel.data?.websiteLink ?? "",
        phoneNumber: responseModel.data?.shopMobileNumber,
        paymentMethods: responseModel.data?.paymentModeNames?.map((id) => id).toList() ?? [],
        financeMethods: responseModel.data?.financerData?.map((financer) =>
            FinanceMethods(
                financeName: financer.name ?? "",
                financeLogo: financer.image ?? "")).toList() ?? [],
        recentPhotos: responseModel.data?.storePhoto ?? [],
        brands: responseModel.data?.brandNames ?? [],
        productCatalogList: responseModel.data?.productPhoto?.map((toElement) => ProductCatalog(
            productId: "",
            productLogo: toElement.url ?? "",
            productName: toElement.label ?? ""
        )).toList() ?? [],
        termsAndConditions : StoreSectionEntity(
          title: 'Store Term & Conditions',
          isExpanded: true,
          content: responseModel.data?.storeTc ?? ""
        ),
        promotions: responseModel.data?.promotions?.map((promotion) =>
            PromotionsEntity(
              id: promotion.id ?? "",
              storeName: responseModel.data?.storeName ?? "",
              productName: promotion.name ?? "",
              mrpPrice: (promotion.mrpValue ?? 0).toString(),
              discountedPrice: (promotion.offerPriceValue ?? 0).toString(),
              finalPrice: (promotion.finalPrice ?? 0).toString(),
              cashback:( promotion.cashbackValue ?? 0).toString(),
              cashBackType: promotion.cashbackType ?? "",
              discountPercent: (promotion.discountPercentage ?? 0).toString(),
              badge: promotion.type ?? "",
              validUntil: LocalDateUtils.convertUtcToLocal(DateTime.parse(promotion.endDate ?? DateTime.now.toString())).toString(),
              image: promotion.productImages ?? [],
              isFavorite: promotion.isFavorite ?? false,
              isCoupon: false,
              soldOut: promotion.soldOut ?? false,
            )).toList() ?? [],
        gstNumber: responseModel.data?.gst ?? 'N/A',
        socialMedia: SocialMediaLinks(
          facebook: responseModel.data?.facebook,
          instagram: responseModel.data?.instagram,
          direction: responseModel.data?.mapUrl,
          whatsApp: responseModel.data?.shopWhatsapNumber,
        ),
        defaultImage: responseModel.data?.defaultImage ?? 0,
      );
    }else{
      throw const ServerFailure();
    }
  }

  @override
  Future<List<StoreEntity>> getStoreWithPromotions(String moduleName, String categoryId, num pageNumber,String? searchValue) async {

    final requestModel = GetStoreWithPromotionsRequestModel(
      categoryIds: categoryId == "all_id" ? [] : [int.parse(categoryId.toString())],
      groupBy: moduleName,
      limit: 10,
      page: int.parse(pageNumber.toString()),
      search: searchValue
    );
    final responseModel = await handleApiCall(_apiService.getDealsAndFaydaStoreList(requestModel));
    if(responseModel.success == true) {
      final storeList = <StoreEntity>[];
      for (var result in responseModel.data!.result!) {
        final storeEntity = StoreEntity(
          storeId: result.store?.id ?? "",
          storeImage: result.store?.storeLogo ?? "",
          storeName: result.store?.storeName ?? "",
          storeLocation: result.store?.address ?? "",
          storeTag: result.store?.storeType.toString() ?? "",
          isFeatured: false,
          promotions: result.promotions?.map((promotion) =>
              PromotionsEntity(
                id: promotion.promotionId ?? "",
                storeName: result.store?.storeName ?? "",
                productName: promotion.name ?? "",
                mrpPrice: (promotion.mrpValue ?? 0).toString(),
                discountedPrice: (promotion.offerPriceValue ?? 0).toString(),
                finalPrice: (promotion.finalPrice ?? 0).toString(),
                cashback: (promotion.cashbackValue ?? 0).toString(),
                cashBackType: promotion.cashbackType ?? "",
                discountPercent: (promotion.discountPercentage ?? 0).toString(),
                badge: promotion.type ?? "",
                validUntil: LocalDateUtils.convertUtcToLocal(DateTime.parse(promotion.endDate ?? DateTime.now.toString())).toString(),
                image: promotion.productImages ?? [],
                isFavorite: promotion.isFavorite ?? false,
                isCoupon: false,
                soldOut: promotion.soldOut ?? false,
              )).toList() ?? [],
        );
        storeList.add(storeEntity);
      }
      return storeList;
    }else{
      final storeList = <StoreEntity>[];
      return storeList;
      }
    }

  @override
  Future<String> addRemoveFavorite(String promotionId, bool isFavorite) async {
    if(!isFavorite){
      final responseModel = await handleApiCall(_apiService.addFavorite(AddFavoriteRequestModel(promotionId: promotionId)));
      if(responseModel.success == true){
        return "Success";
      }else{
        return "Failed";
      }
    }else{
      final responseModel = await handleApiCall(_apiService.removeFavorite(promotionId));
      if(responseModel.success == true){
        return "Success";
      }else{
        return "Failed";
      }
    }
  }

  @override
  Future<List<FaydaStoreEntity>> getFaydaStores(String categoryId, num pageNumber,String? searchValue,String? from) async {
    final requestModel = GetFaydaStoreRequest(
      categoryId: categoryId == "all_id" ? null : categoryId.toString(),
      limit: 10,
      page: int.parse(pageNumber.toString()),
      search: searchValue == "" ? null : searchValue,
      onlyWithBeneficiary: from != null ? true : null
    );
    final responseModel = await handleApiCall(_apiService.getFaydaStoreList(requestModel));
    if(responseModel.success == true){
      if(responseModel.data != null){
        final storeList = <FaydaStoreEntity>[];
        for (var data in responseModel.data!.rows!) {
          bool checkIfOpen() {
            if (data.openOn == null || data.openingTime == null || data.closingTime == null) {
              return false;
            }

            final now = DateTime.now();
            if (!data.openOn!.contains(now.weekday)) {
              return false;
            }

            try {
              // Try parsing with minutes first (h:mm a), then without (h a)
              DateTime parsedOpenTime;
              DateTime parsedCloseTime;
              
              try {
                final timeFormatWithMinutes = DateFormat('h:mm a');
                parsedOpenTime = timeFormatWithMinutes.parse(data.openingTime!);
                parsedCloseTime = timeFormatWithMinutes.parse(data.closingTime!);
              } catch (e) {
                final timeFormatWithoutMinutes = DateFormat('h a');
                parsedOpenTime = timeFormatWithoutMinutes.parse(data.openingTime!);
                parsedCloseTime = timeFormatWithoutMinutes.parse(data.closingTime!);
              }
              
              // Create DateTime objects for today with the parsed times (set minutes to 0)
              final openTime = DateTime(now.year, now.month, now.day, parsedOpenTime.hour, 0);
              final closeTime = DateTime(now.year, now.month, now.day, parsedCloseTime.hour, 0);
              
              // Check if current time is between opening and closing times
              // Store is open if: now >= openTime AND now < closeTime
              return (now.isAfter(openTime) || now.isAtSameMomentAs(openTime)) && now.isBefore(closeTime);

            } catch (e) {
              // In case of any parsing error
              return false;
            }
          }

          String formatOperatingHours() {
            if(data.openingTime == null || data.closingTime == null) return 'N/A';
            return _formatTimeWithoutMinutes(data.closingTime);
          }
          String getStoreImage() {
            if (data.storePhoto != null && data.storePhoto!.isNotEmpty) {
              final defaultImageIndex = data.defaultImage ?? 0;
              if (defaultImageIndex >= 0 && defaultImageIndex < data.storePhoto!.length) {
                final selectedPhoto = data.storePhoto![defaultImageIndex];
                if (selectedPhoto.isNotEmpty) {
                  return ApiConstants.s3BucketPathWithoutSlash + selectedPhoto;
                }
              }
            }
            return ApiConstants.s3BucketPathWithoutSlash + (data.storeLogo ?? "");
          }

          final storeEntity = FaydaStoreEntity(
            faydaStoreId: data.id ?? "",
            merchantId: data.merchantId ?? "",
            storeName: data.storeName ?? "",
            storeImage: getStoreImage(),
            types: data.productCategoryNames ?? [],
            location: data.address ?? "",
            isCoupons: false,
            isOpen: checkIfOpen(),
            activeDealCount: data.promotions?.length.toString() ?? "",
            closeTime: formatOperatingHours(),
            total: responseModel.data?.total ?? 0,
            productCategories: data.productCategoryData?.map((category) =>
                ProductCategoryEntity(
                  categoryId: category.categoryId ?? "",
                  categoryName: category.categoryName ?? "",
                  categoryLogo: category.categoryLogo ?? "",
                  subcategories: category.subcategory?.map((sub) =>
                      SubcategoryEntity(
                        id: sub.id ?? "",
                        subcategoryName: sub.subcategoryName ?? "",
                      ),
                  ).toList() ?? [],
                ),).toList() ?? [],
          );
          storeList.add(storeEntity);
        }
        return storeList;
      }else{
       return [];
      }
    }else{
      throw const ServerFailure(message: "Something went wrong");
    }
  }
}

class CategoryMockedData {
  static final categories = [
    const CategoryEntity(id: 1, label: "All Deals", image: "assets/images/all_deal.webp"),
    const CategoryEntity(id: 2, label: "Hot Deal", image: "assets/images/hot_deal.webp"),
    const CategoryEntity(id: 3, label: "Shop Now", image: "assets/images/shop_now.webp"),
    const CategoryEntity(id: 4, label: "New Arrivals", image: "assets/images/new_arrivals.webp"),
  ];
}

class ReferData {
  static final referralData = [
    const CategoryEntity(id: 1, label: "All", image: "assets/images/hot_deal.webp"),
    const CategoryEntity(id: 2, label: "Successful", image: "assets/images/shop_now.webp"),
    const CategoryEntity(id: 3, label: "Pending", image: "assets/images/new_arrivals.webp"),
  ];
}

