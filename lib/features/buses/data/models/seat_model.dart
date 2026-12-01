class SeatModel {
  final String seatNumber;
  final String seatType; // 'lower', 'upper', 'side_lower', 'side_upper'
  final bool isAvailable;
  final bool isSelected;
  final bool isFemale;
  final bool isMale;
  final String? passengerName;
  final String? gender;
  final double price;
  final bool isLadiesSeat;
  final bool isWindowSeat;
  final bool isAisleSeat;

  SeatModel({
    required this.seatNumber,
    required this.seatType,
    this.isAvailable = true,
    this.isSelected = false,
    this.isFemale = false,
    this.isMale = false,
    this.passengerName,
    this.gender,
    this.price = 0.0,
    this.isLadiesSeat = false,
    this.isWindowSeat = false,
    this.isAisleSeat = false,
  });

  SeatModel copyWith({
    String? seatNumber,
    String? seatType,
    bool? isAvailable,
    bool? isSelected,
    bool? isFemale,
    bool? isMale,
    String? passengerName,
    String? gender,
    double? price,
    bool? isLadiesSeat,
    bool? isWindowSeat,
    bool? isAisleSeat,
  }) {
    return SeatModel(
      seatNumber: seatNumber ?? this.seatNumber,
      seatType: seatType ?? this.seatType,
      isAvailable: isAvailable ?? this.isAvailable,
      isSelected: isSelected ?? this.isSelected,
      isFemale: isFemale ?? this.isFemale,
      isMale: isMale ?? this.isMale,
      passengerName: passengerName ?? this.passengerName,
      gender: gender ?? this.gender,
      price: price ?? this.price,
      isLadiesSeat: isLadiesSeat ?? this.isLadiesSeat,
      isWindowSeat: isWindowSeat ?? this.isWindowSeat,
      isAisleSeat: isAisleSeat ?? this.isAisleSeat,
    );
  }
}

class SeatLayout {
  final List<List<SeatModel?>> seats;
  final int totalRows;
  final int seatsPerRow;
  final String busType;
  final String layoutType; // '2+1', '2+2', '1+1'

  SeatLayout({
    required this.seats,
    required this.totalRows,
    required this.seatsPerRow,
    required this.busType,
    required this.layoutType,
  });
}

class SelectedSeat {
  final String seatNumber;
  final String seatType;
  final double price;
  final String passengerName;
  final String firstName;
  final String lastName;
  final String gender;
  final int age;
  final dynamic seatDetail; // Will store the actual SeatDetail object from API

  SelectedSeat({
    required this.seatNumber,
    required this.seatType,
    required this.price,
    required this.passengerName,
    this.firstName = '',
    this.lastName = '',
    required this.gender,
    required this.age,
    this.seatDetail, // Optional - contains full seat pricing info
  });
}
