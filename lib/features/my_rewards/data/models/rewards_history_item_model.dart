class RewardsHistoryItemModel {
  final String id;
  final String userId;
  final String coins;
  final String luckyCoupons;
  final String transactionType;
  final String source;
  final String? referenceId;
  final String description;
  final int quantity;
  final int totalAmount;
  final String transferType;
  final String? invoiceNumber;
  final String? createdAt;
  final int isDeleted;
  final int isCpOver;
  final String sourceLabel;
  final StoreDetailsModel? storeDetails;

  RewardsHistoryItemModel({
    required this.id,
    required this.userId,
    required this.coins,
    required this.luckyCoupons,
    required this.transactionType,
    required this.source,
    this.referenceId,
    required this.description,
    required this.quantity,
    required this.totalAmount,
    required this.transferType,
    this.invoiceNumber,
    this.createdAt,
    required this.isDeleted,
    required this.isCpOver,
    required this.sourceLabel,
    this.storeDetails,
  });

  factory RewardsHistoryItemModel.fromJson(Map<String, dynamic> json) =>
      RewardsHistoryItemModel(
        id: json['id'] ?? '',
        userId: json['userId'] ?? '',
        coins: json['coins'] ?? '0',
        luckyCoupons: json['luckyCoupons'] ?? '0',
        transactionType: json['transactionType'] ?? '',
        source: json['source'] ?? '',
        referenceId: json['referenceId'],
        description: json['description'] ?? '',
        quantity: json['quantity'] ?? 0,
        totalAmount: json['totalAmount'] ?? 0,
        transferType: json['transferType'] ?? '',
        invoiceNumber: json['invoiceNumber'],
        isDeleted: json['isDeleted'] ?? 0,
        createdAt: json['createdAt'],
        isCpOver: json['isCpOver'] ?? 0,
        sourceLabel: json['sourceLabel'] ?? '',
        storeDetails: json['storeDetails'] != null
            ? StoreDetailsModel.fromJson(json['storeDetails'])
            : null,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'coins': coins,
    'luckyCoupons': luckyCoupons,
    'transactionType': transactionType,
    'source': source,
    'referenceId': referenceId,
    'description': description,
    'quantity': quantity,
    'totalAmount': totalAmount,
    'transferType': transferType,
    'createdAt': createdAt,
    'invoiceNumber': invoiceNumber,
    'isDeleted': isDeleted,
    'isCpOver': isCpOver,
    'sourceLabel': sourceLabel,
    'storeDetails': storeDetails?.toJson(),
  };
}

class StoreDetailsModel {
  final String id;
  final String storeName;
  final String state;
  final String cityId;
  final String zipCode;
  final String address;
  final String cityName;
  final String stateName;

  StoreDetailsModel({
    required this.id,
    required this.storeName,
    required this.state,
    required this.cityId,
    required this.zipCode,
    required this.address,
    required this.cityName,
    required this.stateName,
  });

  factory StoreDetailsModel.fromJson(Map<String, dynamic> json) => StoreDetailsModel(
    id: json['id'] ?? '',
    storeName: json['storeName'] ?? '',
    state: json['state'] ?? '',
    cityId: json['cityId'] ?? '',
    zipCode: json['zipCode'] ?? '',
    address: json['address'] ?? '',
    cityName: json['cityName'] ?? '',
    stateName: json['stateName'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'storeName': storeName,
    'state': state,
    'cityId': cityId,
    'zipCode': zipCode,
    'address': address,
    'cityName': cityName,
    'stateName': stateName,
  };
}