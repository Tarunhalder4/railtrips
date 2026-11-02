class HotelBookResponse {
  final String refNum;
  final Booking booking;
  final Status status;

  HotelBookResponse({
    required this.refNum,
    required this.booking,
    required this.status,
  });

  factory HotelBookResponse.fromJson(Map<String, dynamic> json) {
    return HotelBookResponse(
      refNum: json['ref_num'] ?? '',
      booking: Booking.fromJson(json['Booking'] ?? {}),
      status: Status.fromJson(json['Status'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ref_num': refNum,
      'Booking': booking.toJson(),
      'Status': status.toJson(),
    };
  }
}

class Booking {
  final String bookingStatus;
  final String voucherStatus;
  final String confirmationNo;
  final String bookingId;
  final String bookingRefNo;

  Booking({
    required this.bookingStatus,
    required this.voucherStatus,
    required this.confirmationNo,
    required this.bookingId,
    required this.bookingRefNo,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      bookingStatus: json['BookingStatus'] ?? '',
      voucherStatus: json['VoucherStatus'] ?? '',
      confirmationNo: json['ConfirmationNo'] ?? '',
      bookingId: json['BookingId'] ?? '',
      bookingRefNo: json['BookingRefNo'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'BookingStatus': bookingStatus,
      'VoucherStatus': voucherStatus,
      'ConfirmationNo': confirmationNo,
      'BookingId': bookingId,
      'BookingRefNo': bookingRefNo,
    };
  }
}

class Status {
  final String code;
  final String description;

  Status({
    required this.code,
    required this.description,
  });

  factory Status.fromJson(Map<String, dynamic> json) {
    return Status(
      code: json['Code'] ?? '',
      description: json['Description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Code': code,
      'Description': description,
    };
  }
}

