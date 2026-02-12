import '../../../../core/constants/constant.dart';
import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/handle_api_call.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../market_place_ads/data/model/market_place_ad_get_all_request_model.dart';
import '../../../profile/data/models/profile_update_request_model.dart';
import '../../../service_provider/data/models/sp_category_model.dart';
import '../../domain/entities/banner_entity.dart';
import '../../domain/entities/market_place_entity.dart';
import '../../domain/entities/service_category.dart';
import '../../domain/entities/wallet_entity.dart';


abstract class HomeRemoteDataSource {
  Future<WalletEntity> getWalletDetails(String userId);
  Future<List<MarketplaceItemEntity>> getMarketPlace();
  Future<List<BannerEntity>> getBannerList(String forPage);
  Future<List<ServiceCategory>> getProductCategories();
  Future<List<SPCategoryModel>> getServiceCategories();
  Future<String> saveNewFcmToken(String newFcmToken,String userId);
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final ApiService _apiService;

  HomeRemoteDataSourceImpl(this._apiService);

  @override
  Future<List<MarketplaceItemEntity>> getMarketPlace() async {
    final request = MarketPlaceGetAllRequestModel(
      limit: 10,
      page: 1,
      status: ["Active"],
    );
    final responseModel = await handleApiCall(_apiService.getMarketPlaceSellList(request));
    if(responseModel.success ?? false){
      final marketPlaceList = <MarketplaceItemEntity>[];
      for(var product in responseModel.data?.result ?? []) {
        marketPlaceList.add(MarketplaceItemEntity(
          id: product.id ?? "",
          name: product.title ?? "",
          price: product.sellingPrice.toString(),
          shareInfo: product.whatsAppNo,
          additionalInfo: product.address,
          imageUrl: (product.images != null && product.images!.isNotEmpty) ? product.images[0] : "",
        ));
      }
        return marketPlaceList;
    }else{
      return [];
    }
  }

  @override
  Future<WalletEntity> getWalletDetails(String userId) async {
    final readData = sl<ReadSecureDataUseCase>();
    final userName = await readData(key: SharedPreferenceKeys.userName);
    // Use current city for display (the city user is currently viewing)
    // Fallback to default city if current city is not set
    var cityName = await readData(key: SharedPreferenceKeys.currentCityName);
    if (cityName == null || cityName.isEmpty) {
      cityName = await readData(key: SharedPreferenceKeys.userDefaultCityName);
    }
    final userProfilePic = await readData(key: SharedPreferenceKeys.userProfilePicture);
    final responseModel = await handleApiCall(_apiService.getWalletDetails(userId));
    if(responseModel.success == true){
      return WalletEntity(
          userName: userName ?? "",
          cityName: cityName ?? "Update City",
          profileImage: userProfilePic ?? "",
          faydaCoupons: responseModel.data?.faydaCoupons ?? 0,
          faydaCoins: responseModel.data?.faydaCoins ?? 0,
          lifetimeCash: responseModel.data?.lifetimeCash ?? 0,
          currentLockedCoins: responseModel.data?.currentLockedCoins ?? 0,
          otbBalance: responseModel.data?.otbBalance ?? 0,
          coinsExpiryDate: responseModel.data?.coinsExpiryDate
      );
    }else{
      return const WalletEntity(
          userName: "",
          cityName: "",
          profileImage: "",
          faydaCoupons: 0,
          faydaCoins: 0,
          currentLockedCoins: 0,
          otbBalance: 0,
          lifetimeCash: 0,
          coinsExpiryDate: null,
      );
    }
  }

  @override
  Future<List<BannerEntity>> getBannerList(String forPage) async {
    final responseModel = await handleApiCall(_apiService.getBannerList());
    if(responseModel.success == true){
      final bannerList = <BannerEntity>[];
      switch (forPage){
        case Constant.bannerForHomeP1: {
          for(var imageUrl in responseModel.data?.homeP1! ?? []){
            bannerList.add(BannerEntity(bannerImageUrl: imageUrl));
          }
        }
        break;
        case Constant.bannerForHomeP2: {
          for(var imageUrl in responseModel.data?.homeP2! ?? []){
            bannerList.add(BannerEntity(bannerImageUrl: imageUrl));
          }
        }
        break;
        case Constant.bannerForHomeP3: {
          for(var imageUrl in responseModel.data?.homeP3! ?? []){
            bannerList.add(BannerEntity(bannerImageUrl: imageUrl));
          }
        }
        break;
        case Constant.bannerForDealP1: {
          for(var imageUrl in responseModel.data?.dealP1 ?? []){
            bannerList.add(BannerEntity(bannerImageUrl: imageUrl));
          }
        }
        break;
        case Constant.bannerFaydaStoreP1: {
          for(var imageUrl in responseModel.data?.faydaStoreP1! ?? []){
            bannerList.add(BannerEntity(bannerImageUrl: imageUrl));
          }
        }
        break;
        case Constant.bannerClassifiedAdsP1: {
          for(var imageUrl in responseModel.data?.classifiedAdsP1! ?? []){
            bannerList.add(BannerEntity(bannerImageUrl: imageUrl));
          }
        }
        break;
        case Constant.bannerMarketplaceP1: {
          for(var imageUrl in responseModel.data?.marketplaceP1! ?? []){
            bannerList.add(BannerEntity(bannerImageUrl: imageUrl));
          }
        }
        break;
        case Constant.bannerServiceProviderP1: {
          for(var imageUrl in responseModel.data?.serviceProviderP1! ?? []){
            bannerList.add(BannerEntity(bannerImageUrl: imageUrl));
          }
        }
        break;
      }
      return bannerList;
    }else{
      return [];
    }

  }

  @override
  Future<List<ServiceCategory>> getProductCategories() async {
    final response = await handleApiCall(_apiService.getProductCategories());
    if(response.success ?? false){
      final categories = <ServiceCategory>[];
      for(var category in response.data?.item ?? []){
        categories.add(ServiceCategory(
          id: category.id ?? 0,
          name: category.name ?? "",
          logo: category.logo ?? "",
        ));
      }
      return categories;
    }
    else{
      return throw Exception('Something Went Wrong');
    }
  }


  @override
  Future<List<SPCategoryModel>> getServiceCategories() async{
    final response = await handleApiCall(_apiService.getServiceCategory());
    if(response.success){
      return response.data;
    }
    else{
      return throw Exception('Something Went Wrong');
    }
  }

  @override
  Future<String> saveNewFcmToken(String newFcmToken, String userId) async {
    final request = ProfileUpdateRequestModel(fcmToken: newFcmToken);
    final response = await handleApiCall(_apiService.updateProfile(userId, request));
    if(response.success ?? false){
      return "Success";
    }else{
      return "Failed";
    }
  }
}