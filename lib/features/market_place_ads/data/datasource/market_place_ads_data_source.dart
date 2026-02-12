import '../../../../core/constants/constant.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/handle_api_call.dart';
import '../../../classified_ads/domain/entities/created_job.dart';
import '../../domain/entities/market_ad.dart';
import '../model/market_place_ad_create_request_model.dart';
import '../model/market_place_ad_get_all_request_model.dart';
import '../model/market_place_ad_request_model.dart';

abstract class MarketPlaceAdsRemoteDataSource {
  Future<List<MarkerPlaceAd>> getMarketplaces(String userId,String forWho,num pageNumber,String categoryId,String? searchValue);
  Future<MarkerPlaceAd> getProductAdDetails(String productId);
  Future<CreatedJobAd> createProductAd(MarketplaceRequestModel ad, num stateId);
}

class MarketPlaceAdsRemoteDataSourceImpl implements MarketPlaceAdsRemoteDataSource {
  final ApiService apiService;

  MarketPlaceAdsRemoteDataSourceImpl({required this.apiService});

  @override
  Future<CreatedJobAd> createProductAd(MarketplaceRequestModel model,num stateId) async {
    final requestModel = MarketPlaceAdCreateRequestModel(
      title: model.title,
      categoryId: model.serviceCategoryId,
      sellingPrice: model.sellingPrice,
      description: model.description,
      stateId: stateId,
      zipCode: model.zipCode,
      cityName: model.cityName,
      address: model.address,
      phone: model.phone,
      images: model.images,
      whatsAppNo: model.whatsAppNo,
      alternatePhone: model.alternatePhone,
      adsStartDate: model.adsStartDate.toString(),
      adsEndDate: model.adsEndDate.toString(),
    );

    final responseModel  = await handleApiCall(apiService.createMarketPlaceSell(requestModel));
    if(responseModel.success ?? false){
      return CreatedJobAd(uniqueId: responseModel.data?.uniqueId ?? "", status: "Success");
    }else{
      throw ServerException(message: responseModel.message ?? "Something Went Wrong!");
    }
  }

  @override
  Future<List<MarkerPlaceAd>> getMarketplaces(String userId, String forWho, num pageNumber,String categoryId,String? searchValue) async {
    final request = MarketPlaceGetAllRequestModel(
     // serviceCategoryIds: forWho == Constant.mySelfAds ? userId : categoryId == "" ? null : categoryId,
      serviceCategoryIds: categoryId == "" ? null : categoryId,
      customerId: forWho == Constant.mySelfAds ? userId : "",
      limit: 10,
      page: pageNumber.toInt(),
      status: forWho == Constant.mySelfAds ? ["In Draft", "Active", "Inactive", "Pending", "Declined", "Expired"] : ["Active"],
      search: (searchValue ?? "").isEmpty ? null : searchValue,
    );
    final responseModel = await handleApiCall(apiService.getMarketPlaceSellList(request));
    if(responseModel.success ?? false){
      final marketPlaceList = <MarkerPlaceAd>[];
      for(var product in responseModel.data?.result ?? []){
        marketPlaceList.add(
          MarkerPlaceAd(
            title: product.title ?? "--",
            phoneNumber: product.phone ?? "--",
            alternatePhoneNumber: product.alternatePhone ?? "--",
            sellingPrice: product.sellingPrice != null ? product.sellingPrice.toString() :"--",
            address: product.address != null && product.address != "" ? '${product.address ?? ["-"]}, ${product.cityName ?? ["-"]}' : '${product.cityName ?? ["-"]}',
            whatsappNumber: product.whatsAppNo ?? "--",
            adsStartDate: product.adsStartDate != null ? DateTime.parse(product.adsStartDate.toString()) : DateTime.now(),
            adsEndDate: product.adsEndDate != null ? DateTime.parse(product.adsEndDate.toString()) : DateTime.now(),
            description: product.description ?? "--",
            status: product.status ?? "--",
            productId : product.id ?? "--",
            uniqueId: product.uniqueId ?? "--",
            zipCode: product.zipCode ?? "--",
            categoryName: product.category != null ? product.category.name ?? "--" : "--",
            categoryId: product.categoryId,
            logo: product.images.isNotEmpty ? product.images[0] : "", productImages: product.images ?? [],
          )
        );
      }
      return marketPlaceList;
    }else{
      return [];
    }
  }

  @override
  Future<MarkerPlaceAd> getProductAdDetails(String productId) async {
    final responseModel = await handleApiCall(apiService.getMarketPlaceSellById(productId));
    if(responseModel.success ?? false){
      final markerPlaceAd = MarkerPlaceAd(
        title: responseModel.data?.title ?? "--",
        phoneNumber: responseModel.data?.phone ?? "--",
        alternatePhoneNumber: responseModel.data?.alternatePhone ?? "--",
        sellingPrice: responseModel.data?.sellingPrice.toString() ?? "--",
        address: responseModel.data?.address != null && responseModel.data?.address != "" ? '${responseModel.data?.address?? ["-"]}, ${responseModel.data?.cityName?? ["-"]}' : '${responseModel.data?.cityName ?? ["-"]}',
        whatsappNumber: responseModel.data?.whatsAppNo ?? "--",
        adsStartDate: responseModel.data?.adsStartDate != null ? DateTime.parse(responseModel.data!.adsStartDate.toString()) : DateTime.now(),
        adsEndDate: responseModel.data?.adsEndDate != null ? DateTime.parse(responseModel.data!.adsEndDate.toString()) : DateTime.now(),
        description: responseModel.data?.description ?? "--",
        status: responseModel.data?.status ?? "--",
        productId : responseModel.data?.id ?? "--",
        uniqueId: responseModel.data?.uniqueId ?? "--",
        zipCode: responseModel.data?.zipCode ?? "--",
        categoryName: responseModel.data?.category != null ? responseModel.data?.category?.name ?? "--" : "--",
        logo: responseModel.data?.images != null && responseModel.data!.images!.isNotEmpty ? responseModel.data!.images![0] : "",
        productImages: responseModel.data?.images ?? [],
      );
      return markerPlaceAd;
    }else{
      throw ServerException(message: "");
    }
  }
}