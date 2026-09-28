class BusCity {
  final int id;
  final int cityId;
  final String cityName;

  BusCity({required this.id, required this.cityId, required this.cityName});

  factory BusCity.fromJson(Map<String, dynamic> json) {
    return BusCity(
      id: json['id'],
      cityId: json['cityId'],
      cityName: json['cityName'],
    );
  }

  Map<String, dynamic> toJson() { return { 'id': id, 'cityId': cityId, 'cityName': cityName, }; }

}