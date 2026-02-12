class NotificationModel {
  final String? messageId;
  final String? title;
  final String? body;
  final Map<String, dynamic> data;
  final String? spinConfigId;
  final String? defaultCityId;
  final String? coins;
  final String? couponsCount;
  final String notificationType;
  final DateTime receivedTime;
  final bool isShown; // Track if popup has been shown for this notification

  NotificationModel({
    required this.messageId,
    required this.data,
    required this.notificationType,
    required this.receivedTime,
    this.title,
    this.body,
    this.spinConfigId,
    this.defaultCityId,
    this.coins,
    this.couponsCount,
    this.isShown = false,
  });

  Map<String, dynamic> toJson() => {
    'messageId': messageId,
    'title': title,
    'body': body,
    'data': data,
    'type': notificationType,
    'spinConfigId': spinConfigId,
    'defaultCityId': defaultCityId,
    'coins': coins,
    'couponsCount': couponsCount,
    'receivedTime': receivedTime.toIso8601String(),
    'isShown': isShown,
  };

  factory NotificationModel.fromJson(Map<String, dynamic> json) => NotificationModel(
      messageId: json['messageId'],
      title: json['title'],
      body: json['body'],
      data: Map<String, dynamic>.from(json['data']),
      notificationType: json['type'] ?? '',
      spinConfigId: json['spinConfigId'],
      defaultCityId: json['defaultCityId'],
      coins: json['coins'],
      couponsCount: json['couponsCount'],
      receivedTime: DateTime.parse(json['receivedTime']),
      isShown: json['isShown'] ?? false,
    );
}