class CityAddressEntity {
  final String? id;
  final String? addressLine;

  CityAddressEntity({this.id, this.addressLine});

  factory CityAddressEntity.fromJson(Map<String, dynamic> json) => CityAddressEntity(id: json['id'], addressLine: json['addressLine']);
}
