
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../features/classified_ads/data/model/classified_ad_create_request_model.dart';
import '../../features/classified_ads/data/model/classified_ad_details_response_model.dart';
import '../../features/classified_ads/data/model/classified_ad_get_all_request_model.dart';
import '../../features/classified_ads/data/model/classified_ad_get_all_response_model.dart';
import '../../features/classified_ads/data/model/create_classified_ad_response_model.dart';
import '../../features/coupons/data/model/get_coupons_request_model.dart';
import '../../features/coupons/data/model/get_coupons_response_model.dart';
import '../../features/deals/data/models/add_favorite_request_model.dart';
import '../../features/deals/data/models/get_fayda_store_request.dart';
import '../../features/deals/data/models/get_fayda_store_response_model.dart';
import '../../features/deals/data/models/get_promotions_details_response_model.dart';
import '../../features/deals/data/models/get_promotions_list_response_model.dart';
import '../../features/deals/data/models/get_store_details_response_model.dart';
import '../../features/deals/data/models/get_store_with_promotions_request_model.dart';
import '../../features/deals/data/models/get_store_with_promotions_response_model.dart';
import '../../features/home/data/models/announcement_request_model.dart';
import '../../features/home/data/models/announcement_response_model.dart';
import '../../features/home/data/models/get_banners_response_model.dart';
import '../../features/home/data/models/get_wallet_response_model.dart';
import '../../features/market_place_ads/data/model/market_place_ad_create_request_model.dart';
import '../../features/market_place_ads/data/model/market_place_ad_get_all_request_model.dart';
import '../../features/market_place_ads/data/model/market_place_details_response_model.dart';
import '../../features/market_place_ads/data/model/market_place_get_all_response_model.dart';
import '../../features/market_place_ads/data/model/product_categories_response_model.dart';
import '../../features/my_rewards/data/models/rewards_history_response_model.dart';
import '../../features/onboarding/data/models/app_init_request_model.dart';
import '../../features/onboarding/data/models/app_init_response_model.dart';
import '../../features/onboarding/data/models/faq_response_model.dart';
import '../../features/onboarding/data/models/logout_request_model.dart';
import '../../features/onboarding/data/models/logout_response_model.dart';
import '../../features/onboarding/data/models/referral_response_model.dart';
import '../../features/onboarding/data/models/refresh_token_request_model.dart';
import '../../features/onboarding/data/models/refresh_token_response_model.dart';
import '../../features/onboarding/data/models/send_otp_request_model.dart';
import '../../features/onboarding/data/models/sent_otp_response_model.dart';
import '../../features/onboarding/data/models/term_and_conditions_response_model.dart';
import '../../features/onboarding/data/models/verify_otp_request_model.dart';
import '../../features/onboarding/data/models/verify_otp_response_model.dart';
import '../../features/pay/data/model/fund_transfer_request_model.dart';
import '../../features/pay/data/model/send_otp_wallet_request_model.dart';
import '../../features/pay/data/model/send_otp_wallet_response_model.dart';
import '../../features/pay/data/model/verify_otp_request_model.dart';
import '../../features/profile/data/models/city_response_model.dart';
import '../../features/profile/data/models/generic_response_model.dart';
import '../../features/profile/data/models/get_user_details_response_model.dart';
import '../../features/profile/data/models/profile_update_request_model.dart';
import '../../features/profile/data/models/user_profile_response_model.dart';
import '../../features/reward_calculator/data/model/get_reward_calculator_request_model.dart';
import '../../features/reward_calculator/data/model/get_reward_calculator_response_model.dart';
import '../../features/service_provider/data/models/my_role_request_model.dart';
import '../../features/service_provider/data/models/service_providers_list_request_model.dart';
import '../../features/service_provider/data/models/sp_category_model.dart';
import '../../features/service_provider/data/models/sp_list_model.dart';
import '../../features/service_provider/data/models/success_response.dart';
import '../../features/service_provider/data/models/work_area_response_model.dart';
import '../../features/spin_the_wheel/data/models/clame_points_request_model.dart';
import '../../features/spin_the_wheel/data/models/spin_response_model.dart';
import '../../features/upcoming_event/data/model/get_events_request_model.dart';
import '../../features/upcoming_event/data/model/get_events_response_model.dart';
import '../../features/upcoming_event/data/model/get_winner_list_request_model.dart';
import '../../features/upcoming_event/data/model/get_winner_list_response_model.dart';
import '../helper/image_upload_helper/data/model/image_upload_request.dart';
import '../helper/image_upload_helper/data/model/presigned_url_response.dart';
import 'api_constants.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: "")
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST(ApiConstants.sendOtp)
  Future<SendOtpResponseModel> sendOtp(@Body() SendOtpRequestModel request);

  @POST(ApiConstants.appVersion)
  Future<AppInitResponseModel> appVersion(@Body() AppInitRequestModel request);

  @POST(ApiConstants.verifyOtp)
  Future<VerifyOtpResponseModel> verifyOtp(@Body() VerifyOtpRequestModel request);

  @GET(ApiConstants.getTc)
  Future<TermAndConditionsResponseModel> getTc(@Query("type") String type);

  @GET(ApiConstants.checkReferralCode)
  Future<ReferralResponseModel> checkReferralCode(@Path("referral_code") String referralCode);

  @POST(ApiConstants.resendOtp)
  Future<SendOtpResponseModel> resendOtp(@Body() SendOtpRequestModel request);

  @POST(ApiConstants.logout)
  Future<LogoutResponseModel> logout(@Body() LogoutRequestModel request);

  @POST(ApiConstants.refreshToken)
  Future<RefreshTokenResponseModel> refreshToken(@Body() RefreshTokenRequestModel request);

  @GET(ApiConstants.cities)
  Future<CityResponseModel> getCities();

  @PUT(ApiConstants.updateProfile)
  Future<UserProfileResponseModel> updateProfile(@Path("id") String useId, @Body() ProfileUpdateRequestModel request);

  @GET(ApiConstants.updateProfile)
  Future<GetUserDetailsResponseModel> getUserProfile(@Path("id") String useId);

  @DELETE(ApiConstants.deleteAccount)
  Future<GenericResponseModel> deleteAccount(@Path("id") String customerId);


  @GET(ApiConstants.getSpinTheWheel)
  Future<SpinResponseModel> getSpinTheWheel(@Path("id") String notificationSpinId);

  @POST(ApiConstants.claimPrize)
  Future<GenericResponseModel> claimPrize(@Body() ClamePointsRequestModel request);

  @POST(ApiConstants.getPresignedUrl)
  Future<PresignedUrlResponse> getPresignedCall(@Body() ImageUploadPresignedRequest body);

  @POST(ApiConstants.createClassifiedJobs)
  Future<CreateClassifiedAdResponseModel> createClassifiedJobs(@Body() ClassifiedAdCreateRequestModel request);

  @POST(ApiConstants.getClassifiedJobList)
  Future<ClassifiedAdGetAllResponseModel> getClassifiedJobList(@Body() ClassifiedAdGetAllRequestModel request);

  @GET(ApiConstants.getClassifiedJobById)
  Future<ClassifiedAdDetailsResponseModel> getClassifiedJobById(@Path("id") String id);

  @GET(ApiConstants.serviceCategory)
  Future<ServiceCategoryResponse> getServiceCategory();

  @POST(ApiConstants.serviceList)
  Future<ServiceProviderListResponse> getServiceProviderList(@Body() ServiceProvidersListRequestModel request);

  @POST(ApiConstants.createServiceProvider)
  Future<SuccessResponse> createServiceProvider(@Body() MyRoleRequestModel request);

  @PUT(ApiConstants.updateServiceProvider)
  Future<SuccessResponse> updateServiceProvider(@Path("id") String id,@Body() MyRoleRequestModel request);

  @POST(ApiConstants.getCities)
  Future<WorkAreaResponseModel> getWorkArea();

  @POST(ApiConstants.createMarketPlaceSell)
  Future<CreateClassifiedAdResponseModel> createMarketPlaceSell(@Body() MarketPlaceAdCreateRequestModel request);

  @POST(ApiConstants.getMarketPlaceSellList)
  Future<MarketPlaceGetAllResponseModel> getMarketPlaceSellList(@Body() MarketPlaceGetAllRequestModel request);

  @GET(ApiConstants.getMarketPlaceSellById)
  Future<MarketPlaceDetailsResponseModel> getMarketPlaceSellById(@Path("id") String id);

  @GET(ApiConstants.getProductCategories)
  Future<ProductCategoriesResponseModel> getProductCategories();

  @POST(ApiConstants.dealsAndFaydaStoreList)
  Future<GetStoreWithPromotionsResponseModel> getDealsAndFaydaStoreList(@Body()  GetStoreWithPromotionsRequestModel request);

  @POST(ApiConstants.dealsAndFaydaStoreList)
  Future<GetPromotionsListResponseModel> getPromotionsList(@Body()  GetStoreWithPromotionsRequestModel request);

  @GET(ApiConstants.getPromotionsDetails)
  Future<GetPromotionsDetailsResponseModel> getPromotionsDetails(@Path("id") String promotionId);

  @POST(ApiConstants.addFavorite)
  Future<GenericResponseModel> addFavorite(@Body() AddFavoriteRequestModel request);

  @DELETE(ApiConstants.removeFavorite)
  Future<GenericResponseModel> removeFavorite(@Path("id") String promotionId);

  @GET(ApiConstants.getStoreDetails)
  Future<GetStoreDetailsResponseModel> getStoreDetails(@Path("id") String storeId);

  @POST(ApiConstants.getFaydaStores)
  Future<GetFaydaStoreResponseModel> getFaydaStoreList(@Body()  GetFaydaStoreRequest request);

  @GET(ApiConstants.getBannerList)
  Future<GetBannersResponseModel> getBannerList();

  @GET(ApiConstants.getWalletDetails)
  Future<GetWalletResponseModel> getWalletDetails(@Path("userId") String userId);

  @POST(ApiConstants.upcomingEvents)
  Future<GetEventsResponseModel> getUpcomingEvents(@Body()  GetEventsRequestModel request);


  @POST(ApiConstants.couponsList)
  Future<GetCouponsResponseModel> getCouponsList(@Body() GetCouponsRequestModel request);


  @GET(ApiConstants.rewardList)
  Future<RewardsHistoryResponseModel> getRewardListWithPagination({
    @Query("page") required int page,
    @Query("limit") required int limit,
  });

  @POST(ApiConstants.winnerList)
  Future<GetWinnerListResponseModel> getWinnerList(@Body() GetWinnerListRequestModel request);

  @POST(ApiConstants.rewardCalculator)
  Future<GetRewardCalculatorResponseModel> rewardCalculator(@Body() GetRewardCalculatorRequestModel request);

  @POST(ApiConstants.storeList)
  Future<GenericResponseModel> storeList(@Body() GetRewardCalculatorRequestModel request);

  @GET(ApiConstants.faqList)
  Future<FaqResponseModel> faqList();

  @POST(ApiConstants.appAnnouncements)
  Future<AnnouncementResponseModel> appAnnouncements(@Body() AnnouncementRequestModel request);


  @GET(ApiConstants.serverStatus)
  Future<GenericResponseModel> serverStatus();

  @POST(ApiConstants.createWallet)
  Future<GenericResponseModel> createWallet();

  @POST(ApiConstants.redeemSentOtpWallet)
  Future<SendOtpWalletResponseModel> redeemSentOtpWallet(@Body() SendOtpWalletResquestModel request);

  @POST(ApiConstants.verifyOtpWallet)
  Future<GenericResponseModel> verifyOtpWallet(@Body() VerifyOtpWalletRequestModel request);

  @POST(ApiConstants.fundTransferWallet)
  Future<GenericResponseModel> fundTransferWallet(@Body() FundTransferRequestModel request);


}
