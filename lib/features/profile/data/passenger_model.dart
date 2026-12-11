class PassengerModel {
  int id;
  String? gender;
  String fullName;
  String age;
  String nationality;
  String passportNumber;
  String dateOfBirth;

  PassengerModel({
    required this.id,
    this.gender,
    required this.fullName,
    required this.age,
    required this.nationality,
    this.passportNumber = "",
    this.dateOfBirth = "",
  });

  // Object ko Map/JSON mein convert karne ke liye
  Map<String, dynamic> toJson() {
    return {
      'id':id,
      'gender': gender,
      'fullName': fullName,
      'age': age,
      'nationality': nationality,
      'passportNumber': passportNumber,
      'dateOfBirth': dateOfBirth,
    };
  }

  // JSON se wapas Object banane ke liye
  factory PassengerModel.fromJson(Map<String, dynamic> json) {
    return PassengerModel(
      id: json['id'],
      gender: json['gender'],
      fullName: json['fullName'] ?? '',
      age: json['age'] ?? '',
      nationality: json['nationality'] ?? '',
      passportNumber: json['passportNumber'] ?? '',
      dateOfBirth: json['dateOfBirth'] ?? '',
    );
  }
}