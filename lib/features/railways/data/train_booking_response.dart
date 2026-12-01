class TrainBookingResponse {
  final String bookingId;
  final String trainNumber;
  final String trainName;
  final String fromCode;
  final String fromName;
  final String toCode;
  final String toName;
  final String departure;
  final String arrival;
  final String date;
  final String day;
  final String classCode;
  final String mobile;
  final List<Passenger> passengers;

  TrainBookingResponse({
    required this.bookingId,
    required this.trainNumber,
    required this.trainName,
    required this.fromCode,
    required this.fromName,
    required this.toCode,
    required this.toName,
    required this.departure,
    required this.arrival,
    required this.date,
    required this.day,
    required this.classCode,
    required this.mobile,
    required this.passengers,
  });

  factory TrainBookingResponse.fromJson(Map<String, dynamic> json) {
    return TrainBookingResponse(
      bookingId: json['bookingId'] ?? '',
      trainNumber: json['trainNumber'] ?? '',
      trainName: json['trainName'] ?? '',
      fromCode: json['fromCode'] ?? '',
      fromName: json['fromName'] ?? '',
      toCode: json['toCode'] ?? '',
      toName: json['toName'] ?? '',
      departure: json['departure'] ?? '',
      arrival: json['arrival'] ?? '',
      date: json['date'] ?? '',
      day: json['day'] ?? '',
      classCode: json['classCode'] ?? '',
      mobile: json['mobile'] ?? '',
      passengers: (json['passengers'] as List<dynamic>? ?? [])
          .map(
            (e) => Passenger.fromJson(e),
      )
          .toList(),
    );
  }
}

class Passenger {
  final String name;
  final int age;
  final String gender;
  final String berth;

  Passenger({
    required this.name,
    required this.age,
    required this.gender,
    required this.berth,
  });

  factory Passenger.fromJson(Map<String, dynamic> json) {
    return Passenger(
      name: json['name'] ?? '',
      age: json['age'] ?? 0,
      gender: json['gender'] ?? '',
      berth: json['berth'] ?? '',
    );
  }
}