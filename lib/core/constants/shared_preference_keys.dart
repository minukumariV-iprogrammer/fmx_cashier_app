
class SharedPreferenceKeys {
  static const String userCityId = 'user_city_id';
  static const String fcmToken = 'fcm_token';

  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userCityName = 'user_city_name';
  static const String userStateName = 'user_state_name';
  static const String userStateId = 'user_state_id';
  static const String kycStatus = 'kyc_status';
  static const String walletExists = 'wallet_exists';
  static const String newUserKey = 'new_user';
  static const String notifications = 'notifications';

  static const String userDetails = 'user_details';
  static const String userPhone = 'user_phone';
  static const String userName = 'user_name';
  static const String referralCode = 'referral_code';
  static const String userDateOfBirth = 'user_date_of_birth';
  static const String userGender = 'user_gender';
  static const String userProfilePicture = 'user_profile_picture';
  static const String userPan = 'user_pan';
  static const String userEmail = 'user_email';

  static const String userId = 'user_id';
  static const String userRoleRoleId = 'user_role_id';
  static const String userRoleName = 'user_role_name';
  static const String userRoleType = 'user_role_type';

  static const String kSelectedLanguageKey = 'selected_language';

  static const String serviceCategoryList = "service_category_list";
  static const String productCategoryList = "product_category_list";

  static const String spinConfigId = "spin_config_id";
  static const String userDefaultCityId = 'user_default_city_id';
  static const String userDefaultCityName = 'user_default_city_name';
  static const String userDefaultStateName = 'user_default_state_name';
  static const String userDefaultStateId = 'user_default_state_id';
  
  // Current viewing city (temporary, can be changed)
  static const String currentCityId = 'current_city_id';
  static const String currentCityName = 'current_city_name';
  static const String currentStateName = 'current_state_name';
  static const String currentStateId = 'current_state_id';

  static const String tncList = "tnc_list";
  static const String termsAndConditionsUrl = "terms_and_conditions_url";

  /// Key to track if spin dialog was dismissed (X button clicked)
  static String spinDialogDismissed(String spinConfigId) => "spin_dialog_dismissed_$spinConfigId";

  /// Key to track if user actually played/spun the wheel
  static String spinPlayed(String spinConfigId) => "spin_played_$spinConfigId";

  /// Key to track if user clicked "Remind me later" for personal details bottom sheet
  static const String personalDetailsRemindLater = 'personal_details_remind_later';

}