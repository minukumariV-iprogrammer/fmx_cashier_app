import 'rewards_history_item_entity.dart';

class RewardsHistoryEntity {
  final List<RewardsHistoryItemEntity> items;
  final int count;

  RewardsHistoryEntity({
    required this.items,
    required this.count,
  });
}
