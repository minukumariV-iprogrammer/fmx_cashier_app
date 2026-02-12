import '../../config/flavor_config.dart';

class ApiConstants {
  ///s3 bucket constants
  static String s3BucketPathWithoutSlash = FlavorConfig.isProduction() ?
  "https://d21dalrz5l3lid.cloudfront.net" : "https://dwlvudc6zkn9h.cloudfront.net";

  /// Auth Apis
  static const String customer = "customer";
  static const String appVersion = "/api/masters/app-version";
  static const String sendOtp = "/api/auth/send-otp";
  static const String verifyOtp = "/api/auth/verify-otp";
  static const String resendOtp = "/api/auth/resend-otp";
  static const String logout = "/api/auth/logout";
  static const String refreshToken = "/api/auth/refresh-token";
  static const String checkReferralCode = "/api/customers/check-referral/{referral_code}";
  static const String cities = "/api/cities";
  static const String getTc = "/api/masters/get-tc";

  /// Update Profile
  static const String updateProfile = "/api/customers/{id}";
  static const String deleteAccount = "/api/customers/{id}";
  static const String getWalletDetails = "/api/customer-wallets/getCurrentBalance/{userId}";

  /// Spin the wheel
  static const String getSpinTheWheel = "/api/spin/configuration/{id}";
  static const String claimPrize = "/api/spin/claim";

  /// presigned url
  static const String getPresignedUrl = '/api/presignedurl';

  /// Classified Job
  static const String createClassifiedJobs = "/api/classified-ads";
  static const String getClassifiedJobList = "/api/classified-ads/list";
  static const String getClassifiedJobById = "/api/classified-ads/{id}";

  /// Market Place Sell
  static const String createMarketPlaceSell = "/api/marketplace";
  static const String getMarketPlaceSellList = "/api/marketplace/list";
  static const String getMarketPlaceSellById = "/api/marketplace/{id}";
  static const String getProductCategories = "/api/categories/find-all";

  /// Service provider
  static const String serviceCategory = '/api/service-categories';
  static const String serviceList = '/api/service-providers/list';
  static const String createServiceProvider = '/api/service-providers';
  static const String updateServiceProvider = '/api/service-providers/{id}';
  static const String getCities = '/api/cities/get-address';

  /// Deals and FaydaStore
  static const String dealsAndFaydaStoreList = '/api/deals';
  static const String getPromotionsDetails = '/api/promotions/{id}';
  static const String addFavorite = '/api/deals/favorites';
  static const String removeFavorite = '/api/deals/favorites/{id}';
  static const String getStoreDetails = '/api/store/get-details/{id}';
  static const String getFaydaStores = '/api/store/get-fayda-stores';

  ///Banner
  static const String getBannerList = '/api/banners/app-banners';

  ///Upcoming Events
  static const String upcomingEvents = '/api/events/configurations';
  static const String winnerList = '/api/events/winner-list';

  /// Customer Referral List
  static const String customerReferralList =
      '/api/customers/referrals/{user_id}';

  /// My Coupons
  static const String couponsList = '/api/coupons';

  /// My Rewards
  static const String rewardList = "/api/customer-wallets/rewards-history";

  ///Reward Calculator
  static const String rewardCalculator = "/api/store/calculate-gift-voucher";
  static const String storeList = "/api/store/list";

  /// FAQS
  static const String faqList = "/api/masters/faqs";
  static const String appAnnouncements = "/api/announcements/list";
  static const String storeReferrals =
      "/api/customers/store-referrals/{user_id}";

  // Encash Wallet
  static const String serverStatus = "/api/redeem/health-check";
  static const String createWallet = "/api/wallet";
  static const String redeemSentOtpWallet = "/api/redeem/send-otp";
  static const String verifyOtpWallet = "/api/wallet/kyc";
  static const String fundTransferWallet = "/api/redeem/fund-transfer";
}
