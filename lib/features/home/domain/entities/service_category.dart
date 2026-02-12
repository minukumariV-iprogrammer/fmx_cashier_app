class ServiceCategory {
  final String? id;
  final String? name;
  final String? logo;

  ServiceCategory({this.id, this.name, this.logo});

  factory ServiceCategory.fromJson(Map<String, dynamic> json) => ServiceCategory(
      id: json['id'],
      name: json['name'],
      logo: json['logo'],
    );

  Map<String, dynamic> toJson() => {
      'id': id,
      'name': name,
      'logo': logo,
    };
}