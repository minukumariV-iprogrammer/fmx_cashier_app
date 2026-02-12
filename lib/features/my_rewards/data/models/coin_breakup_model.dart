class CoinBreakupModel {
  final num referral;
  final num store;
  final num games;
  final num coins;

  CoinBreakupModel({
    required this.referral,
    required this.store,
    required this.games,
    required this.coins,
  });

  factory CoinBreakupModel.fromJson(Map<String, dynamic> json) => CoinBreakupModel(
    referral: json['referral'] ?? 0,
    store: json['store'] ?? 0,
    games: json['games'] ?? 0,
    coins: json['coins'] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'referral': referral,
    'store': store,
    'games': games,
    'coins': coins,
  };

  num get total => referral + store + games + coins;

  double getReferralPercentage() => total > 0 ? (referral / total) * 100 : 0;
  double getStorePercentage() => total > 0 ? (store / total) * 100 : 0;
  double getGamesPercentage() => total > 0 ? (games / total) * 100 : 0;
  double getCoinsPercentage() => total > 0 ? (coins / total) * 100 : 0;

  // Helper method to create from rewards history items
  static CoinBreakupModel fromRewardsHistory(List<dynamic> rewardsItems) {
    num referral = 0;
    num store = 0;
    num games = 0;
    num coins = 0;

    for (var item in rewardsItems) {
      final coinsValue = int.tryParse(item.coins?.toString() ?? '0') ?? 0;
      final source = item.source?.toString().toLowerCase() ?? '';
      
      if (source.contains('referral')) {
        referral += coinsValue;
      } else if (source.contains('store') || source.contains('shop')) {
        store += coinsValue;
      } else if (source.contains('game')) {
        games += coinsValue;
      } else {
        coins += coinsValue;
      }
    }

    return CoinBreakupModel(
      referral: referral,
      store: store,
      games: games,
      coins: coins,
    );
  }
}
