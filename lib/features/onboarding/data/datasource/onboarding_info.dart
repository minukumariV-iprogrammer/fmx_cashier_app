class OnboardingInfo {
  final String imageAsset;
  final String title;
  final String description;

  OnboardingInfo({
    required this.imageAsset,
    required this.title,
    required this.description,
  });
}

// Define your onboarding content
final List<OnboardingInfo> onboardingPages = [
  OnboardingInfo(
    imageAsset: 'assets/images/onboarding_info_one.webp',
    title: 'Shop & Earn Fayda Rewards!',
    description: 'Shop at your FaydaMX stores & earn Fayda coins & coupons on every purchase',
  ),
  OnboardingInfo(
    imageAsset: 'assets/images/onboarding_info_two.webp',
    title: 'Redeem Fayda Coins for Real Cash!',
    description: 'Redeem your Fayda coins easily via OxyMoney App.',
  ),
  OnboardingInfo(
    imageAsset: 'assets/images/onboarding_info_three.webp',
    title: 'Win Big with Lucky Draws!',
    description: 'Use Coupons for Exciting Jackpot Draws and win amazing prizes',
  ),
];