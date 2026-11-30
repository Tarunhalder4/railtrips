class TrainBookingRequest {
  final String trainNumber;
  final String from;
  final String to;
  final String date;
  final String classCode;
  final String mobile;
  final List<PassengerRequest> passengers;

  TrainBookingRequest({
    required this.trainNumber,
    required this.from,
    required this.to,
    required this.date,
    required this.classCode,
    required this.mobile,
    required this.passengers,
  });

  Map<String, dynamic> toJson() {
    return {
      "trainNumber": trainNumber,
      "from": from,
      "to": to,
      "date": date,
      "classCode": classCode,
      "mobile": mobile,
      "passengers": passengers
          .map((passenger) => passenger.toJson())
          .toList(),
    };
  }
}



class PassengerRequest {
  final String name;
  final int age;
  final String gender;
  final String berth;

  PassengerRequest({
    required this.name,
    required this.age,
    required this.gender,
    required this.berth,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "age": age,
      "gender": gender,
      "berth": berth,
    };
  }
}