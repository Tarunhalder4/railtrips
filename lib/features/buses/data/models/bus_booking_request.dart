import 'dart:convert';

BusBookingRequest busBookingRequestFromJson(String str) =>
    BusBookingRequest.fromJson(json.decode(str));

String busBookingRequestToJson(BusBookingRequest data) =>
    json.encode(data.toJson());

class BusBookingRequest {
  final String agentId;
  String refNum;
  final String traceId;
  final String resultIndex;
  final String boardingPointId;
  final String droppingPointId;
  final String origin;
  final String destination;
  final String journeyDate;
  final String responseType;
  final List<Passenger> passenger;

  BusBookingRequest({
    required this.agentId,
    required this.refNum,
    required this.traceId,
    required this.resultIndex,
    required this.boardingPointId,
    required this.droppingPointId,
    required this.origin,
    required this.destination,
    required this.journeyDate,
    required this.responseType,
    required this.passenger,
  });

  factory BusBookingRequest.fromJson(Map<String, dynamic> json) =>
      BusBookingRequest(
        agentId: json["agentId"] ?? '',
        refNum: json["ref_num"] ?? '',
        traceId: json["traceId"] ?? '',
        resultIndex: json["resultIndex"] ?? '',
        boardingPointId: json["boardingPointId"] ?? '',
        droppingPointId: json["droppingPointId"] ?? '',
        origin: json["origin"] ?? '',
        destination: json["destination"] ?? '',
        journeyDate: json["journeyDate"] ?? '',
        responseType: json["responseType"] ?? '',
        passenger: json["passenger"] == null
            ? []
            : List<Passenger>.from(
            json["passenger"].map((x) => Passenger.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "agentId": agentId,
    "ref_num": refNum,
    "traceId": traceId,
    "resultIndex": resultIndex,
    "boardingPointId": boardingPointId,
    "droppingPointId": droppingPointId,
    "origin": origin,
    "destination": destination,
    "journeyDate": journeyDate,
    "responseType": responseType,
    "passenger": List<dynamic>.from(passenger.map((x) => x.toJson())),
  };
}

class Passenger {
  final String title;
  final String firstName;
  final String lastName;
  final int age;
  final int gender;
  final String address;
  final String phoneno;
  final String email;
  final String idType;
  final String idNumber;
  final bool leadPassenger;
  final int passengerId;
  final Seat seat;

  Passenger({
    required this.title,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.gender,
    required this.address,
    required this.phoneno,
    required this.email,
    required this.idType,
    required this.idNumber,
    required this.leadPassenger,
    required this.passengerId,
    required this.seat,
  });

  factory Passenger.fromJson(Map<String, dynamic> json) => Passenger(
    title: json["title"] ?? '',
    firstName: json["firstName"] ?? '',
    lastName: json["lastName"] ?? '',
    age: json["age"] ?? 0,
    gender: json["gender"] ?? 0,
    address: json["address"] ?? '',
    phoneno: json["phoneno"] ?? '',
    email: json["email"] ?? '',
    idType: json["idType"] ?? '',
    idNumber: json["idNumber"] ?? '',
    leadPassenger: json["leadPassenger"] ?? false,
    passengerId: json["passengerId"] ?? 0,
    seat: Seat.fromJson(json["seat"] ?? {}),
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "firstName": firstName,
    "lastName": lastName,
    "age": age,
    "gender": gender,
    "address": address,
    "phoneno": phoneno,
    "email": email,
    "idType": idType,
    "idNumber": idNumber,
    "leadPassenger": leadPassenger,
    "passengerId": passengerId,
    "seat": seat.toJson(),
  };
}

class Seat {
  final String seatIndex;
  final Price price;

  Seat({
    required this.seatIndex,
    required this.price,
  });

  factory Seat.fromJson(Map<String, dynamic> json) => Seat(
    seatIndex: json["seatIndex"] ?? '',
    price: Price.fromJson(json["price"] ?? {}),
  );

  Map<String, dynamic> toJson() => {
    "seatIndex": seatIndex,
    "price": price.toJson(),
  };
}

class Price {
  final String currencyCode;
  final double basePrice;
  final double tax;
  final double otherCharges;
  final double discount;
  final double publishedPrice;
  final double publishedPriceRoundedOff;
  final double offeredPrice;
  final double offeredPriceRoundedOff;
  final double agentCommission;
  final double tds;
  final double agentMarkUp;
  final double serviceTax;
  final Gst gst;

  Price({
    required this.currencyCode,
    required this.basePrice,
    required this.tax,
    required this.otherCharges,
    required this.discount,
    required this.publishedPrice,
    required this.publishedPriceRoundedOff,
    required this.offeredPrice,
    required this.offeredPriceRoundedOff,
    required this.agentCommission,
    required this.tds,
    required this.agentMarkUp,
    required this.serviceTax,
    required this.gst,
  });

  factory Price.fromJson(Map<String, dynamic> json) => Price(
    currencyCode: json["currencyCode"] ?? '',
    basePrice: (json["basePrice"] ?? 0).toDouble(),
    tax: (json["tax"] ?? 0).toDouble(),
    otherCharges: (json["otherCharges"] ?? 0).toDouble(),
    discount: (json["Discount"] ?? 0).toDouble(),
    publishedPrice: (json["publishedPrice"] ?? 0).toDouble(),
    publishedPriceRoundedOff:
    (json["publishedPriceRoundedOff"] ?? 0).toDouble(),
    offeredPrice: (json["offeredPrice"] ?? 0).toDouble(),
    offeredPriceRoundedOff:
    (json["offeredPriceRoundedOff"] ?? 0).toDouble(),
    agentCommission: (json["agentCommission"] ?? 0).toDouble(),
    tds: (json["tds"] ?? 0).toDouble(),
    agentMarkUp: (json["agentMarkUp"] ?? 0).toDouble(),
    serviceTax: (json["serviceTax"] ?? 0).toDouble(),
    gst: Gst.fromJson(json["gst"] ?? {}),
  );

  Map<String, dynamic> toJson() => {
    "currencyCode": currencyCode,
    "basePrice": basePrice,
    "tax": tax,
    "otherCharges": otherCharges,
    "Discount": discount,
    "publishedPrice": publishedPrice,
    "publishedPriceRoundedOff": publishedPriceRoundedOff,
    "offeredPrice": offeredPrice,
    "offeredPriceRoundedOff": offeredPriceRoundedOff,
    "agentCommission": agentCommission,
    "tds": tds,
    "agentMarkUp": agentMarkUp,
    "serviceTax": serviceTax,
    "gst": gst.toJson(),
  };
}

class Gst {
  final double cgstAmount;
  final double cgstRate;
  final double cessAmount;
  final double cessRate;
  final double igstAmount;
  final double igstRate;
  final double sgstAmount;
  final double sgstRate;
  final double taxableAmount;

  Gst({
    required this.cgstAmount,
    required this.cgstRate,
    required this.cessAmount,
    required this.cessRate,
    required this.igstAmount,
    required this.igstRate,
    required this.sgstAmount,
    required this.sgstRate,
    required this.taxableAmount,
  });

  factory Gst.fromJson(Map<String, dynamic> json) => Gst(
    cgstAmount: (json["cgstAmount"] ?? 0).toDouble(),
    cgstRate: (json["cgstRate"] ?? 0).toDouble(),
    cessAmount: (json["cessAmount"] ?? 0).toDouble(),
    cessRate: (json["cessRate"] ?? 0).toDouble(),
    igstAmount: (json["igstAmount"] ?? 0).toDouble(),
    igstRate: (json["igstRate"] ?? 0).toDouble(),
    sgstAmount: (json["sgstAmount"] ?? 0).toDouble(),
    sgstRate: (json["sgstRate"] ?? 0).toDouble(),
    taxableAmount: (json["taxableAmount"] ?? 0).toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "cgstAmount": cgstAmount,
    "cgstRate": cgstRate,
    "cessAmount": cessAmount,
    "cessRate": cessRate,
    "igstAmount": igstAmount,
    "igstRate": igstRate,
    "sgstAmount": sgstAmount,
    "sgstRate": sgstRate,
    "taxableAmount": taxableAmount,
  };
}
