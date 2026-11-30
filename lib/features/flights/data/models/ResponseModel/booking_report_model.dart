class BookingReportModel {
  final List<BookingData> data;
  final int totalRecords;

  BookingReportModel({
    required this.data,
    required this.totalRecords,
  });

  factory BookingReportModel.fromJson(Map<String, dynamic> json) {
    return BookingReportModel(
      data: (json['data'] as List<dynamic>)
          .map((item) => BookingData.fromJson(item))
          .toList(),
      totalRecords: json['TotalRecords'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.map((e) => e.toJson()).toList(),
      'TotalRecords': totalRecords,
    };
  }
}

class BookingData {
  final String bookingDate;
  final String departureDate;
  final String bookingId;
  final String refNum;
  final String pnr;
  final String travelerCode;
  final String origin;
  final String destination;
  final String bookingStatus;
  final String baseFare;
  final String tax;
  final String portalCharge;
  final String commission;
  final String tds;
  final String baggagePrice;
  final String mealPrice;
  final String markup;
  final String debitAmount;
  final String invoiceAmount;
  final String apiName;
  final String remark;
  final String reissueCancellationRules;
  // Hotel specific fields
  final String? hotelName;
  final String? roomType;
  final String? address;
  final String? checkIn;
  final String? checkOut;
  final String? confirmationNo;

  BookingData({
    required this.bookingDate,
    required this.departureDate,
    required this.bookingId,
    required this.refNum,
    required this.pnr,
    required this.travelerCode,
    required this.origin,
    required this.destination,
    required this.bookingStatus,
    required this.baseFare,
    required this.tax,
    required this.portalCharge,
    required this.commission,
    required this.tds,
    required this.baggagePrice,
    required this.mealPrice,
    required this.markup,
    required this.debitAmount,
    required this.invoiceAmount,
    required this.apiName,
    required this.remark,
    required this.reissueCancellationRules,
    this.hotelName,
    this.roomType,
    this.address,
    this.checkIn,
    this.checkOut,
    this.confirmationNo,
  });

  factory BookingData.fromJson(Map<String, dynamic> json) {
    return BookingData(
      bookingDate: json['bookingDate'] ?? '',
      departureDate: json['departureDate'] ?? '',
      bookingId: json['bookingId'] ?? '',
      refNum: json['ref_num'] ?? '',
      pnr: json['pnr'] ?? '',
      travelerCode: json['TravelerCode'] ?? '',
      origin: json['origin'] ?? '',
      destination: json['destination'] ?? '',
      bookingStatus: json['bookingStatus'] ?? '',
      baseFare: json['baseFare'] ?? '',
      tax: json['tax'] ?? '',
      portalCharge: json['portalCharge'] ?? '',
      commission: json['commission'] ?? '',
      tds: json['tds'] ?? '',
      baggagePrice: json['baggagePrice'] ?? '',
      mealPrice: json['mealPrice'] ?? '',
      markup: json['markup'] ?? '',
      debitAmount: json['debitAmount'] ?? '',
      invoiceAmount: json['invoiceAmount'] ?? '',
      apiName: json['api_name'] ?? '',
      remark: json['remark'] ?? '',
      reissueCancellationRules: json['reissueCancellationRules'] ?? '',
      hotelName: json['hotelName'],
      roomType: json['roomType'],
      address: json['address'],
      checkIn: json['checkIn'],
      checkOut: json['checkOut'],
      confirmationNo: json['confirmationNo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bookingDate': bookingDate,
      'departureDate': departureDate,
      'bookingId': bookingId,
      'ref_num': refNum,
      'pnr': pnr,
      'TravelerCode': travelerCode,
      'origin': origin,
      'destination': destination,
      'bookingStatus': bookingStatus,
      'baseFare': baseFare,
      'tax': tax,
      'portalCharge': portalCharge,
      'commission': commission,
      'tds': tds,
      'baggagePrice': baggagePrice,
      'mealPrice': mealPrice,
      'markup': markup,
      'debitAmount': debitAmount,
      'invoiceAmount': invoiceAmount,
      'api_name': apiName,
      'remark': remark,
      'reissueCancellationRules': reissueCancellationRules,
      'hotelName': hotelName,
      'roomType': roomType,
      'address': address,
      'checkIn': checkIn,
      'checkOut': checkOut,
      'confirmationNo': confirmationNo,
    };
  }
}
