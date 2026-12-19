class PassengerModel {
  int id;
  String? gender;
  String fullName;
  String lastName;
  String age;
  String mobileNumber;
  String nationality;
  String passportNumber;
  String dateOfBirth;

  PassengerModel({
    required this.id,
    this.gender,
    required this.fullName,
    this.lastName = "",
    required this.age,
    this.mobileNumber = "",
    required this.nationality,
    this.passportNumber = "",
    this.dateOfBirth = "",
  });

  String get displayName {
    final first = fullName.trim();
    final last = lastName.trim();
    if (last.isEmpty) return first;
    if (first.isEmpty) return last;
    return '$first $last';
  }

  // Object ko Map/JSON mein convert karne ke liye
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'gender': gender,
      'fullName': fullName,
      'lastName': lastName,
      'age': age,
      'mobileNumber': mobileNumber,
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
      lastName: json['lastName'] ?? '',
      age: json['age'] ?? '',
      mobileNumber: json['mobileNumber'] ?? '',
      nationality: json['nationality'] ?? '',
      passportNumber: json['passportNumber'] ?? '',
      dateOfBirth: json['dateOfBirth'] ?? '',
    );
  }
}