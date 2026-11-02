class CityModel {
  final String code;
  final String name;
  final String state;
  final String countryCode;

  CityModel({
    required this.code,
    required this.name,
    required this.state,
    required this.countryCode,
  });

  // From JSON
  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      code: json['code'] ?? '',
      name: json['name'] ?? '',
      state: json['state'] ?? '',
      countryCode: json['countryCode'] ?? '',
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
      'state': state,
      'countryCode': countryCode,
    };
  }
}
