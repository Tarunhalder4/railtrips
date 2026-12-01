class HotelBookRequest {
  final String agentId;
  final String bookingCode;
  final bool isVoucherBooking;
  final String guestNationality;
  final double baseFare;
  final double tax;
  final double netAmount;
  final String hotelName;
  final String roomType;
  final String checkInDate;
  final String checkOutDate;
  final String address;
  final String city;
  final List<HotelRoomDetails> hotelRoomsDetails;
  final bool isPackageFare;
  final bool isPackageDetailsMandatory;
  final ArrivalTransport arrivalTransport;

  HotelBookRequest({
    required this.agentId,
    required this.bookingCode,
    required this.isVoucherBooking,
    required this.guestNationality,
    required this.baseFare,
    required this.tax,
    required this.netAmount,
    required this.hotelName,
    required this.roomType,
    required this.checkInDate,
    required this.checkOutDate,
    required this.address,
    required this.city,
    required this.hotelRoomsDetails,
    required this.isPackageFare,
    required this.isPackageDetailsMandatory,
    required this.arrivalTransport,
  });

  factory HotelBookRequest.fromJson(Map<String, dynamic> json) {
    return HotelBookRequest(
      agentId: json['agentId'] ?? '',
      bookingCode: json['bookingCode'] ?? '',
      isVoucherBooking: json['isVoucherBooking'] ?? false,
      guestNationality: json['guestNationality'] ?? '',
      baseFare: (json['baseFare'] ?? 0).toDouble(),
      tax: (json['tax'] ?? 0).toDouble(),
      netAmount: (json['netAmount'] ?? 0).toDouble(),
      hotelName: json['hotelName'] ?? '',
      roomType: json['roomType'] ?? '',
      checkInDate: json['checkInDate'] ?? '',
      checkOutDate: json['checkOutDate'] ?? '',
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      hotelRoomsDetails: (json['hotelRoomsDetails'] as List<dynamic>?)
              ?.map((x) => HotelRoomDetails.fromJson(x))
              .toList() ??
          [],
      isPackageFare: json['isPackageFare'] ?? false,
      isPackageDetailsMandatory: json['isPackageDetailsMandatory'] ?? false,
      arrivalTransport: ArrivalTransport.fromJson(
          json['arrivalTransport'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'agentId': agentId,
      'bookingCode': bookingCode,
      'isVoucherBooking': isVoucherBooking,
      'guestNationality': guestNationality,
      'baseFare': baseFare,
      'tax': tax,
      'netAmount': netAmount,
      'hotelName': hotelName,
      'roomType': roomType,
      'checkInDate': checkInDate,
      'checkOutDate': checkOutDate,
      'address': address,
      'city': city,
      'hotelRoomsDetails':
          hotelRoomsDetails.map((x) => x.toJson()).toList(),
      'isPackageFare': isPackageFare,
      'isPackageDetailsMandatory': isPackageDetailsMandatory,
      'arrivalTransport': arrivalTransport.toJson(),
    };
  }
}

class HotelRoomDetails {
  final List<HotelPassenger> hotelPassenger;

  HotelRoomDetails({
    required this.hotelPassenger,
  });

  factory HotelRoomDetails.fromJson(Map<String, dynamic> json) {
    return HotelRoomDetails(
      hotelPassenger: (json['hotelPassenger'] as List<dynamic>?)
              ?.map((x) => HotelPassenger.fromJson(x))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hotelPassenger': hotelPassenger.map((x) => x.toJson()).toList(),
    };
  }
}

class HotelPassenger {
  final String title;
  final String firstName;
  final String middleName;
  final String lastName;
  final String phoneno;
  final String email;
  final int paxType;
  final bool leadPassenger;
  final int age;
  final String passportNo;
  final String passportIssueDate;
  final String passportExpDate;
  final String pan;
  final String gstNumber;
  final String gstCompanyName;
  final String gstCompanyAddress;
  final String gstCompanyContactNumber;
  final String gstCompanyEmail;

  HotelPassenger({
    required this.title,
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.phoneno,
    required this.email,
    required this.paxType,
    required this.leadPassenger,
    required this.age,
    required this.passportNo,
    required this.passportIssueDate,
    required this.passportExpDate,
    required this.pan,
    required this.gstNumber,
    required this.gstCompanyName,
    required this.gstCompanyAddress,
    required this.gstCompanyContactNumber,
    required this.gstCompanyEmail,
  });

  factory HotelPassenger.fromJson(Map<String, dynamic> json) {
    return HotelPassenger(
      title: json['title'] ?? '',
      firstName: json['firstName'] ?? '',
      middleName: json['middleName'] ?? '',
      lastName: json['lastName'] ?? '',
      phoneno: json['phoneno'] ?? '',
      email: json['email'] ?? '',
      paxType: json['paxType'] ?? 1,
      leadPassenger: json['leadPassenger'] ?? false,
      age: json['age'] ?? 0,
      passportNo: json['passportNo'] ?? '',
      passportIssueDate: json['passportIssueDate'] ?? '',
      passportExpDate: json['passportExpDate'] ?? '',
      pan: json['pan'] ?? '',
      gstNumber: json['gstNumber'] ?? '',
      gstCompanyName: json['gstCompanyName'] ?? '',
      gstCompanyAddress: json['gstCompanyAddress'] ?? '',
      gstCompanyContactNumber: json['gstCompanyContactNumber'] ?? '',
      gstCompanyEmail: json['gstCompanyEmail'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'firstName': firstName,
      'middleName': middleName,
      'lastName': lastName,
      'phoneno': phoneno,
      'email': email,
      'paxType': paxType,
      'leadPassenger': leadPassenger,
      'age': age,
      'passportNo': passportNo,
      'passportIssueDate': passportIssueDate,
      'passportExpDate': passportExpDate,
      'pan': pan,
      'gstNumber': gstNumber,
      'gstCompanyName': gstCompanyName,
      'gstCompanyAddress': gstCompanyAddress,
      'gstCompanyContactNumber': gstCompanyContactNumber,
      'gstCompanyEmail': gstCompanyEmail,
    };
  }
}

class ArrivalTransport {
  final int arrivalTransportType;
  final String transportInfoId;
  final String time;

  ArrivalTransport({
    required this.arrivalTransportType,
    required this.transportInfoId,
    required this.time,
  });

  factory ArrivalTransport.fromJson(Map<String, dynamic> json) {
    return ArrivalTransport(
      arrivalTransportType: json['arrivalTransportType'] ?? 0,
      transportInfoId: json['transportInfoId'] ?? '',
      time: json['time'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'arrivalTransportType': arrivalTransportType,
      'transportInfoId': transportInfoId,
      'time': time,
    };
  }
}

