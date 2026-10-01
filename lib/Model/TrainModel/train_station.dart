// class TrainStation {
//   String? stationCode;
//   String? stationName;
//   String? cityCode;
//   String? cityName;
//   String? stateName;
//
//   TrainStation({
//     this.stationCode,
//     this.stationName,
//     this.cityCode,
//     this.cityName,
//     this.stateName,
//   });
//
//   factory TrainStation.fromJson(
//       Map<String, dynamic> json,
//       ) {
//     return TrainStation(
//       stationCode:
//       json['stationCode']?.toString(),
//
//       stationName:
//       json['stationName']?.toString(),
//
//       cityCode:
//       json['cityCode']?.toString(),
//
//       cityName:
//       json['cityName']?.toString(),
//
//       stateName:
//       json['stateName']?.toString(),
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'stationCode': stationCode,
//       'stationName': stationName,
//       'cityCode': cityCode,
//       'cityName': cityName,
//       'stateName': stateName,
//     };
//   }
// }



class TrainStation {
  String code;
  String name;

  TrainStation({
    required this.code,
    required this.name,
  });

  factory TrainStation.fromJson(Map<String, dynamic> json) {
    return TrainStation(
      code: json['code'] ?? '',
      name: json['name'] ?? '',
    );
  }

  // set stationName(String stationName) {}
  // set stationCode(String stationName) {}

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
    };
  }
}