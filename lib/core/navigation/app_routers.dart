import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../features/classified_ads/presentation/bloc/create_ad/create_ad_bloc.dart';
import '../../features/classified_ads/presentation/bloc/view_ad/classified_ads_bloc.dart';
import '../../features/classified_ads/presentation/screens/classified_ads_details_screen.dart';
import '../../features/classified_ads/presentation/screens/classified_ads_screen.dart';
import '../../features/classified_ads/presentation/screens/classified_my_request_ads_screen.dart';
import '../../features/classified_ads/presentation/screens/create_classified_ad_screen.dart';
import '../../features/classified_ads/presentation/screens/search_classified_ads.dart';
import '../../features/coupons/presentation/screens/coupons_screen.dart';
import '../../features/dashboard/screen/app_dashboard.dart';
import '../../features/deals/presentation/screens/liked_deal_page.dart';
import '../../features/deals/presentation/screens/product_detail_view.dart';
import '../../features/deals/presentation/screens/search_fayda_store.dart';
import '../../features/deals/presentation/screens/search_home_store.dart';
import '../../features/deals/presentation/screens/store_detail_page.dart';
import '../../features/home/presentation/cubit/categories/product_categories_cubit.dart';
import '../../features/home/presentation/pages/notification_page.dart';
import '../../features/language_selection/presentation/screens/language_selection_screen.dart';
import '../../features/market_place_ads/presentation/bloc/create_product/create_market_place_ad_bloc.dart';
import '../../features/market_place_ads/presentation/bloc/view_ad/market_place_ads_bloc.dart';
import '../../features/market_place_ads/presentation/screens/create_market_place_ad_screen.dart';
import '../../features/market_place_ads/presentation/screens/market_place_ads_details_screen.dart';
import '../../features/market_place_ads/presentation/screens/market_place_ads_screen.dart';
import '../../features/market_place_ads/presentation/screens/market_place_by_category_list.dart';
import '../../features/market_place_ads/presentation/screens/market_place_my_request_ads_screen.dart';
import '../../features/market_place_ads/presentation/screens/search_market_place.dart';
import '../../features/my_rewards/presentation/screens/my_rewards_screen.dart';
import '../../features/onboarding/presentation/bloc/login/login_bloc.dart';
import '../../features/onboarding/presentation/bloc/otp/otp_bloc.dart';
import '../../features/onboarding/presentation/cubit/app_inti_cubit.dart';
import '../../features/onboarding/presentation/screens/frequently_asked_questions.dart';
import '../../features/onboarding/presentation/screens/login_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/onboarding/presentation/screens/otp_verification_screen.dart';
import '../../features/onboarding/presentation/screens/splash_page.dart';
import '../../features/pay/presentation/screens/pay_screen.dart';
import '../../features/profile/presentation/bloc/profile/profile_bloc.dart';
import '../../features/profile/presentation/screen/edit_profile_screen.dart';
import '../../features/profile/presentation/screen/personal_details_screen.dart';
import '../../features/profile/presentation/screen/profile_screen.dart';
import '../../features/reward_calculator/presentation/screens/reward_calculator_screen.dart';
import '../../features/service_provider/presentation/my_role/screens/my_role_screen.dart';
import '../../features/service_provider/presentation/screen/my_request_screen.dart';
import '../../features/service_provider/presentation/screen/search_service_provider.dart';
import '../../features/service_provider/presentation/screen/service_provider_screen.dart';
import '../../features/service_provider/presentation/screen/sp_type_screen.dart';
import '../../features/service_provider/presentation/service_provider_detail/screen/service_provider_detail_screen.dart';
import '../../features/spin_the_wheel/presentation/screens/spin_the_wheel_screen.dart';
import '../../features/upcoming_event/presentation/bloc/winner/winner_bloc.dart';
import '../../features/upcoming_event/presentation/screens/upcoming_event_screen.dart';
import '../../features/upcoming_event/presentation/screens/winner_screen.dart';
import '../di/service_locator.dart';
import '../helper/image_upload_helper/view/bloc/image_uploader_bloc.dart';
import '../network/errors/dialog_service.dart';
import '../network/token_service.dart';

class AppRoutes {
  static const String splash = '/';
  static const String languageSelection = '/language_selection';
  static const String login = '/login';
  static const String otp = '/otp/:phoneNumber';
  static const String otpName = 'otp';
  static const String onboardingScreen = '/onboarding/:pageIndex';
  static const String appDashboard = '/app_dashboard';
  static const String spinTheWheel = '/spin_the_wheel';
  static const String productDetails = '/product_details/:productId';
  static const String storeDetails = '/store_details/:storeId';
  static const String likedDealPage = '/liked_deal_page';
  static const String userProfile = '/profiled';
  static const String serviceProviders = '/service_providers';
  static const String searchServiceProviders = '/search_service_providers';
  static const String classifiedAds = '/classified_ads';
  static const String searchClassifiedAds = '/search_classified_ads';
  static const String classifiedAdsDetails = '/classified_ads_details:jobId';
  static const String createClassifiedAdScreen = '/create_classified_ad_screen';
  static const String classifiedMyRequestAdScreen = '/create_classified_my_request_ad_screen';
  // static const String myRole = '/myRole';
  static const String myRole = '/MyRoleScreen';
  static const String myRequest = '/myRequest';
  static const String myServiceDetails = '/myServiceDetails';
  static const String mySpType = '/mySpType';
  static const String marketPlaceAds = '/market_place_ads';
  static const String searchMarketPlaceAds = '/search_market_place_ads';
  static const String marketPlaceAdsDetails = '/market_place_ads_details:jobId';
  static const String marketPlaceAdsCreate = '/market_place_ads_create';
  static const String marketPlaceCategoryList = '/market_place_category_list';
  static const String marketPlaceAdsMyRequest = '/market_place_ads_my_request';
  static const String rewardAndCalculator = '/reward_and_calculator';
  static const String personalDetails = '/personal_details';
  static const String referral = '/referral';
  static const String storeReferral = '/store_referral';
  static const String winnerScreen = '/winner_screen';
  static const String upcomingEvents = '/upcoming_events';
  static const String editPersonalDetails = '/edit_personal_details';
  static const String couponHistory = '/coupon_history';
  static const String searchFaydaStore = '/search_fayda_store';
  static const String searchHomePage = '/search_home_page';
  static const String notifications = '/notifications';
  static const String myRewards = '/my_rewards';
  static String otpPath(String phoneNumber,String referralCode) => '/otp/${Uri.encodeComponent(phoneNumber)}/${Uri.encodeComponent(referralCode)}';
  static const String welcomeCoins = '/welcome-coins';
  static const String faqs = '/faqs';
  static const String pay = '/pay';
}

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

class AppRouter {
  AppRouter._();
  
  /*static void _handleReferralCode(BuildContext context, String referralCode) async {
    if (kDebugMode) {
      print('Handling referral code: $referralCode');
    }
    
    try {
      final tokenService = sl<TokenService>();
      final hasValidTokens = await tokenService.hasValidTokens();
      
      if (hasValidTokens) {
        if (kDebugMode) {
          print('User is logged in, navigating to splash');
        }
        context.replace(AppRoutes.splash);
      } else {
        // User is not logged in, navigate to login with referral code
        if (kDebugMode) {
          print('User is not logged in, navigating to login with referral code');
        }
        context.replace(AppRoutes.login, extra: {'referralCode': referralCode});
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error handling referral code: $e');
      }
      context.replace(AppRoutes.login);
    }
  }*/
  
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    observers: [routeObserver],
    navigatorKey: sl<DialogService>().navigatorKey,
    redirect: (context, state) async {
      final uri = state.uri;
      String? referralCode;

      // Handle referral deep link formats:
      // 1. https://link.faydamx.com/referral/ABC123 (pathSegments: ['referral', 'ABC123'])
      // 2. https://link.faydamx.com/ABC123 (pathSegments: ['ABC123'])
      // 3. myapp://ABC123 (pathSegments: ['ABC123'])
     // if (uri.host == 'link.faydamx.com' || uri.scheme != 'https') {
        if (uri.pathSegments.length == 2 && 
            uri.pathSegments.first == 'referral' && 
            uri.pathSegments.last.length == 6) {
          // Format: /referral/ABC123
          referralCode = uri.pathSegments.last;
        } else if (uri.pathSegments.length == 1 && 
                   uri.pathSegments.first.length == 6) {
          referralCode = uri.pathSegments.first;
        }
    //  }

      if (referralCode != null) {
        final tokenService = sl<TokenService>();
        final hasValidTokens = await tokenService.hasValidTokens();

        if (!hasValidTokens) {
          // Pass referral as query param (cold-start safe)
          return '${AppRoutes.login}?referralCode=$referralCode';
        }

        return AppRoutes.splash;
      }

      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.splash,
        name: AppRoutes.splash,
        builder: (BuildContext context, GoRouterState state) => const SplashScreen(),
      ),

      GoRoute(
        path: AppRoutes.rewardAndCalculator,
        name: AppRoutes.rewardAndCalculator,
        builder: (BuildContext context, GoRouterState state) => const RewardCalculatorScreen(),
      ),

      GoRoute(
        path: AppRoutes.languageSelection,
        name: AppRoutes.languageSelection,
        builder: (BuildContext context, GoRouterState state) => const LanguageSelectionScreen(),
      ),

      GoRoute(
        path: AppRoutes.login,
        name: AppRoutes.login,
        builder: (BuildContext context, GoRouterState state) {
          /*if(state.extra != null){
            final extra = state.extra as Map<String, dynamic>?;
            final referralCode = extra?['referralCode'] as String?;
            return BlocProvider(
              create: (context) => sl<LoginBloc>(),
              child: LoginScreen(referralCode: referralCode),
            );
          }else{
            return BlocProvider(
              create: (context) => sl<LoginBloc>(),
              child: const LoginScreen(),
            );
          }*/
          final referralCode = state.uri.queryParameters['referralCode'];

          return BlocProvider(
            create: (context) => sl<LoginBloc>(),
            child: LoginScreen(referralCode: referralCode),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.notifications,
        name: AppRoutes.notifications,
        builder: (BuildContext context, GoRouterState state) => const NotificationsView(),
      ),

      GoRoute(
        path: AppRoutes.pay,
        name: AppRoutes.pay,
        builder: (BuildContext context, GoRouterState state) => const PayScreen(),
      ),

      GoRoute(
        path: AppRoutes.otp,
        name: AppRoutes.otpName,
        builder: (BuildContext context, GoRouterState routerState) {
          final phoneNumber = routerState.pathParameters['phoneNumber'] ?? 'Unknown Phone';
          final referralCode = routerState.uri.queryParameters['referralCode'];
          final type = routerState.uri.queryParameters['type'];
          final otpRequestId = routerState.uri.queryParameters['otpRequestId'];
          final merchantDetailId = routerState.uri.queryParameters['merchantDetailId'];
          final amount = routerState.uri.queryParameters['amount'];
          final decodedPhoneNumber = Uri.decodeComponent(phoneNumber);
          return BlocProvider(
            create: (context) => sl<OtpBloc>(
              param1: decodedPhoneNumber,
              param2: referralCode,
            ),
            child: OtpVerificationScreen(
                fromWhere: type ?? 'login',
                otpRequestId: otpRequestId,
                merchantDetailId: merchantDetailId,
                amount: amount,
            ),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.onboardingScreen, // Use the pattern
        pageBuilder: (BuildContext context, GoRouterState state) {
          final pageIndex = int.tryParse(state.pathParameters['pageIndex'] ?? '0') ?? 0;
          return CustomTransitionPage<void>(
            key: state.pageKey,
            child: OnboardingScreen(pageIndex: pageIndex),
            transitionDuration: const Duration(milliseconds: 350),
            reverseTransitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: (BuildContext context, Animation<double> animation,
                Animation<double> secondaryAnimation, Widget child) {
              final tween = Tween<Offset>(begin: const Offset(1.0, 0.0), end: Offset.zero);

              final curveTween = CurveTween(curve: Curves.easeInOutCubic); // A nice smooth curve

              return SlideTransition(
                position: animation.drive(tween.chain(curveTween)),
                child: child,
              );
            },
          );
        },
      ),

      GoRoute(
        path: AppRoutes.appDashboard,
        name: AppRoutes.appDashboard,
        builder: (BuildContext context, GoRouterState state) => const AppDashboard(),
      ),

      GoRoute(
        path: AppRoutes.spinTheWheel,
        name: AppRoutes.spinTheWheel,
        builder: (BuildContext context, GoRouterState state) => const SpinTheWheelScreen(),
      ),

      GoRoute(
        path: AppRoutes.productDetails,
        name: AppRoutes.productDetails,
        builder: (BuildContext context, GoRouterState state) {
          final productId = state.pathParameters['productId'] ?? "";
          return ProductDetailsView(productId: productId);
        },
      ),

      GoRoute(
        path: AppRoutes.storeDetails,
        name: AppRoutes.storeDetails,
        builder: (BuildContext context, GoRouterState state) {
          final storeId = state.pathParameters['storeId'] ?? "";
          return StoreDetailPageView(storeId: storeId);
        },
      ),

      GoRoute(
        path: AppRoutes.likedDealPage,
        name: AppRoutes.likedDealPage,
        builder: (BuildContext context, GoRouterState state) => const LikedDealView(),
      ),

      GoRoute(
        path: AppRoutes.userProfile,
        name: AppRoutes.userProfile,
        builder: (BuildContext context, GoRouterState state) => MultiBlocProvider(
            providers: [
              BlocProvider<ProfileBloc>(
                create: (_) => sl<ProfileBloc>()..add(FetchUserDetails()),
              ),
              BlocProvider(
                create: (context) => sl<AppIntiCubit>(),
              ),
            ],
            child: const ProfileScreen(),
          ),
      ),

      GoRoute(
        path: AppRoutes.serviceProviders,
        name: AppRoutes.serviceProviders,
        builder: (BuildContext context, GoRouterState state) => const ServiceProviderView(),
      ),

      GoRoute(
        path: AppRoutes.searchServiceProviders,
        name: AppRoutes.searchServiceProviders,
        builder: (BuildContext context, GoRouterState state) => const SearchServiceProviderView(),
      ),


      GoRoute(
        path: AppRoutes.classifiedAds,
        name: AppRoutes.classifiedAds,
        builder: (BuildContext context, GoRouterState state) => BlocProvider<ClassifiedAdsBloc>(
            create: (_) => sl<ClassifiedAdsBloc>(),
            child: const ClassifiedAdsScreen(),
          ),
      ),
      GoRoute(
        path: AppRoutes.searchClassifiedAds,
        name: AppRoutes.searchClassifiedAds,
        builder: (BuildContext context, GoRouterState state) => const SearchClassifiedAdsView(),
      ),


      GoRoute(
        path: AppRoutes.classifiedAdsDetails,
        name: AppRoutes.classifiedAdsDetails,
        builder: (BuildContext context, GoRouterState routerState) {
          final jobId = routerState.pathParameters['jobId'] ?? 'Unknown Phone';
          final decodedJobId = Uri.decodeComponent(jobId);
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => sl<ClassifiedAdsBloc>(),
              ),
              BlocProvider(
                create: (context) =>
                sl<AppIntiCubit>()
                  ..getTermsAndConditions("JOB"),
              ),
            ],
            child: ClassifiedAddDetailScreen(jobAdId: decodedJobId),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.classifiedMyRequestAdScreen,
        name: AppRoutes.classifiedMyRequestAdScreen,
        builder: (BuildContext context, GoRouterState state) => BlocProvider<ClassifiedAdsBloc>(
            create: (_) => sl<ClassifiedAdsBloc>(),
            child: const ClassifiedAdsMyRequestScreen(),
          ),
      ),

      GoRoute(
        path: AppRoutes.createClassifiedAdScreen,
        name: AppRoutes.createClassifiedAdScreen,
        builder: (BuildContext context, GoRouterState state) => MultiBlocProvider(
            providers: [
              BlocProvider<CreateAdBloc>(
                create: (_) => sl<CreateAdBloc>(),
              ),
              BlocProvider(
                create: (context) => sl<ImageUploadBloc>(),
              ),
            ],
            child: const CreateClassifiedAdScreen(),
          ),
      ),

      GoRoute(
        path: AppRoutes.myRole,
        name: AppRoutes.myRole,
        builder: (BuildContext context, GoRouterState state) => const MyRoleScreen(),
      ),

      GoRoute(
        path: AppRoutes.myRequest,
        name: AppRoutes.myRequest,
        builder: (BuildContext context, GoRouterState state) => const MyRequestScreen(),
      ),

      GoRoute(
        path: AppRoutes.myServiceDetails,
        name: AppRoutes.myServiceDetails,
        builder: (BuildContext context, GoRouterState state) => const ServiceProviderDetailView(),
      ),

      GoRoute(
        path: AppRoutes.mySpType,
        name: AppRoutes.mySpType,
        builder: (BuildContext context, GoRouterState state) => const ServiceProviderTypeView(),
      ),

      GoRoute(
        path: AppRoutes.marketPlaceCategoryList,
        name: AppRoutes.marketPlaceCategoryList,
        builder: (BuildContext context, GoRouterState state) => BlocProvider(
              create: (_) => sl<MarketPlaceAdsBloc>(),
            child: const MarkerPlaceByCategoryList(),
          ),
      ),

      GoRoute(
        path: AppRoutes.marketPlaceAds,
        name: AppRoutes.marketPlaceAds,
        builder: (BuildContext context, GoRouterState state) => MultiBlocProvider(
            providers: [
              BlocProvider<MarketPlaceAdsBloc>(create: (_) => sl<MarketPlaceAdsBloc>()),
              BlocProvider(create: (context) => sl<ProductCategoriesCubit>()..fetchProductCategories()),
            ],
            child: const MarketPlaceAdsScreen(),
          ),
      ),

      GoRoute(
        path: AppRoutes.searchMarketPlaceAds,
        name: AppRoutes.searchMarketPlaceAds,
        builder: (BuildContext context, GoRouterState state) => const SearchMarketPlaceView(),
      ),

      GoRoute(
        path: AppRoutes.marketPlaceAdsDetails,
        name: AppRoutes.marketPlaceAdsDetails,
        builder: (BuildContext context, GoRouterState routerState) {
          final jobId = routerState.pathParameters['jobId'] ?? 'Unknown Phone';
          final decodedJobId = Uri.decodeComponent(jobId);
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => sl<MarketPlaceAdsBloc>(),
              ),
              BlocProvider(
                create: (context) =>
                sl<AppIntiCubit>()
                  ..getTermsAndConditions("MARKETPLACE"),
              ),
            ],
            child: MarketPlaceDetailScreen(productAdId: decodedJobId),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.marketPlaceAdsMyRequest,
        name: AppRoutes.marketPlaceAdsMyRequest,
        builder: (BuildContext context, GoRouterState state) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => sl<ProductCategoriesCubit>()..fetchProductCategories()),
            BlocProvider<MarketPlaceAdsBloc>(create: (_) => sl<MarketPlaceAdsBloc>()),
          ],
          child: const MarketPlaceAdsMyRequestScreen(),
      )),

      GoRoute(
        path: AppRoutes.marketPlaceAdsCreate,
        name: AppRoutes.marketPlaceAdsCreate,
        builder: (BuildContext context, GoRouterState state) => MultiBlocProvider(
            providers: [
              BlocProvider<CreateMarketPlaceAdBloc>(
                create: (_) => sl<CreateMarketPlaceAdBloc>(),
              ),
              BlocProvider(
                create: (context) => sl<ImageUploadBloc>(),
              ),
            ],
            child: const CreateMarketPlaceAdScreen(),
          ),
      ),

      GoRoute(
        path: AppRoutes.searchFaydaStore,
        name: AppRoutes.searchFaydaStore,
        builder: (BuildContext context, GoRouterState state) => const SearchFaydaStoreView(),
      ),

      GoRoute(
        path: AppRoutes.searchHomePage,
        name: AppRoutes.searchHomePage,
        builder: (BuildContext context, GoRouterState state) => const SearchHomeView(),
      ),

      GoRoute(
        path: AppRoutes.personalDetails,
        name: AppRoutes.personalDetails,
        builder: (BuildContext context, GoRouterState state) => BlocProvider(
              create: (_) => sl<ProfileBloc>(),
            child: const PersonalDetailsScreen(),
          ),
      ),

      GoRoute(
        path: AppRoutes.editPersonalDetails,
        name: AppRoutes.editPersonalDetails,
        builder: (BuildContext context, GoRouterState state) => MultiBlocProvider(
              providers: [
                BlocProvider(create: (_) => sl<ImageUploadBloc>()),
                BlocProvider(create: (_) => sl<ProfileBloc>()),
              ],
              child: const EditProfileScreen()),
      ),

      GoRoute(
        path: AppRoutes.winnerScreen,
        name: AppRoutes.winnerScreen,
        builder: (BuildContext context, GoRouterState state) =>
            BlocProvider(
              create: (context) => sl<WinnerBloc>(),
              child: const WinnerScreen(),
            ),
      ),

      GoRoute(
        path: AppRoutes.upcomingEvents,
        name: AppRoutes.upcomingEvents,
        builder: (BuildContext context, GoRouterState state) => const UpcomingEventScreen(),
      ),
      // GoRoute(
      //   path: AppRoutes.couponHistory,
      //   name: AppRoutes.couponHistory,
      //   builder: (BuildContext context, GoRouterState state) => const CouponsScreenView(),
      // ),

      GoRoute(
        path: AppRoutes.couponHistory,
          builder: (context, state) {
            final fromClaim = state.extra == true;
            return CouponsScreenView(fromClaim: fromClaim);
          }
      ),

      GoRoute(
        path: AppRoutes.myRewards,
        name: AppRoutes.myRewards,
        builder: (BuildContext context, GoRouterState state) => const MyRewardsScreen(),
      ),
      GoRoute(
        path: AppRoutes.faqs,
        name: AppRoutes.faqs,
        builder: (BuildContext context, GoRouterState state) => const FrequentlyAskedQuestions(),
      ),
      
      // Route to handle referral codes from deep links
     /* GoRoute(
        path: '/:referralCode',
        builder: (context, state) {
          final referralCode = state.pathParameters['referralCode'] ?? '';
          if (kDebugMode) {
            print('GoRouter handling referral code: $referralCode');
          }

          WidgetsBinding.instance.addPostFrameCallback((_) {
            _handleReferralCode(context, referralCode);
          });
          return const SizedBox.shrink();
        },
      ),*/
    ],
    errorBuilder: (context, state) =>
    Scaffold(
        appBar: AppBar(title: Text('Screen Under development',style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 14.sp,color: Colors.white),)),
        body: Center(child: Image.asset('assets/images/work.webp',height: 100.h,))),
  );
}