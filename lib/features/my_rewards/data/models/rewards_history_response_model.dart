import 'rewards_history_item_model.dart';

class RewardsHistoryResponseModel {
  final bool success;
  final String message;
  final RewardsHistoryItemsModel data;
  final String timestamp;

  RewardsHistoryResponseModel({
    required this.success,
    required this.message,
    required this.data,
    required this.timestamp,
  });

  factory RewardsHistoryResponseModel.fromJson(Map<String, dynamic> json) => RewardsHistoryResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: RewardsHistoryItemsModel.fromJson(json['data'] ?? {}),
      timestamp: json['timestamp'] ?? '',
    );

  Map<String, dynamic> toJson() => {
      'success': success,
      'message': message,
      'data': data.toJson(),
      'timestamp': timestamp,
    };
}

class RewardsHistoryItemsModel {
  final List<RewardsHistoryItemModel> items;
  final int count;

  RewardsHistoryItemsModel({
    required this.items,
    required this.count,
  });

  factory RewardsHistoryItemsModel.fromJson(Map<String, dynamic> json) => RewardsHistoryItemsModel(
      items: (json['items'] as List<dynamic>?)
          ?.map((item) => RewardsHistoryItemModel.fromJson(item))
          .toList() ?? [],
      count: json['count'] ?? 0,
    );

  Map<String, dynamic> toJson() => {
      'items': items.map((item) => item.toJson()).toList(),
      'count': count,
    };
}
