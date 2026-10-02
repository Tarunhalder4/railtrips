import '../ResponseModel/ssr_response.dart';

class BookLCCRequest1 {
  final String agentId;
  final String traceId;
  final String resultIndex;
  final String airlineCode;
  final bool domestic;
  final String origin;
  final String destination;
  final String journeyDate;
  final bool isPriceChangeAccepted;
  final List<Passenger1> passengers;

  BookLCCRequest1({
    required this.agentId,
    required this.traceId,
    required this.resultIndex,
    required this.airlineCode,
    required this.domestic,
    required this.origin,
    required this.destination,
    required this.journeyDate,
    required this.isPriceChangeAccepted,
    required this.passengers,
  });

  factory BookLCCRequest1.fromJson(Map<String, dynamic> json) {
    return BookLCCRequest1(
      agentId: json['agentId'],
      traceId: json['traceId'],
      resultIndex: json['resultIndex'],
      airlineCode: json['airlineCode'],
      domestic: json['domestic'],
      origin: json['origin'],
      destination: json['destination'],
      journeyDate: json['journeyDate'],
      isPriceChangeAccepted: json['isPriceChangeAccepted'],
      passengers: (json['passengers'] as List<dynamic>)
          .map((e) => Passenger1.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'agentId': agentId,
      'traceId': traceId,
      'resultIndex': resultIndex,
      'airlineCode': airlineCode,
      'domestic': domestic,
      'origin': origin,
      'destination': destination,
      'journeyDate': journeyDate,
      'isPriceChangeAccepted': isPriceChangeAccepted,
      'passengers': passengers.map((e) => e.toJson()).toList(),
    };
  }
}

class Passenger1 {
  final String paxType;
  final String title;
  final String firstName;
  final String lastName;
  final String dateOfBirth;
  final String gender;
  final Fare1 fare;
  String? baggage;
  //List<MealDynamicReq>? mealDynamic;
  List<Map<String, dynamic>>? mealDynamic;
  String? seat;
  //List<MealDynamicReq>? meal;
  List<Map<String, dynamic>>? meal;
  final String addressLine1;
  final String countryCode;
  final String nationality;
  final String cellCountryCode;
  final String contactNo;
  final String email;
  final String isLeadPax;

  Passenger1({
    required this.paxType,
    required this.title,
    required this.firstName,
    required this.lastName,
    required this.dateOfBirth,
    required this.gender,
    required this.fare,
    this.baggage,
    this.mealDynamic,
    this.seat,
    this.meal,
    required this.addressLine1,
    required this.countryCode,
    required this.nationality,
    required this.cellCountryCode,
    required this.contactNo,
    required this.email,
    required this.isLeadPax,
  });

  factory Passenger1.fromJson(Map<String, dynamic> json) {
    return Passenger1(
      paxType: json['paxType'],
      title: json['title'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      dateOfBirth: json['dateOfBirth'],
      gender: json['gender'],
      fare: Fare1.fromJson(json['fare']),
      baggage: json['baggage'],
      mealDynamic: json['mealDynamic'],
      meal: json['Meal'],
      seat: json['seat'],
      addressLine1: json['addressLine1'],
      countryCode: json['countryCode'],
      nationality: json['nationality'],
      cellCountryCode: json['cellCountryCode'],
      contactNo: json['contactNo'],
      email: json['email'],
      isLeadPax: json['isLeadPax'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'paxType': paxType,
      'title': title,
      'firstName': firstName,
      'lastName': lastName,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
      'fare': fare.toJson(),
      'baggage': baggage,
      'mealDynamic': mealDynamic,
      'seat': seat,
      'Meal': meal,
      'addressLine1': addressLine1,
      'countryCode': countryCode,
      'nationality': nationality,
      'cellCountryCode': cellCountryCode,
      'contactNo': contactNo,
      'email': email,
      'isLeadPax': isLeadPax,
    };
  }
}

class Fare1 {
  final num baseFare;
  final num tax;
  final num yqTax;
  final int additionalTxnFeeOfrd;
  final int additionalTxnFeePub;
  final int airTransFee;
  final int transactionFee;

  Fare1({
    required this.baseFare,
    required this.tax,
    required this.yqTax,
    required this.additionalTxnFeeOfrd,
    required this.additionalTxnFeePub,
    required this.airTransFee,
    required this.transactionFee,
  });

  factory Fare1.fromJson(Map<String, dynamic> json) {
    return Fare1(
      baseFare: json['baseFare'],
      tax: json['tax'],
      yqTax: json['yqTax'],
      additionalTxnFeeOfrd: json['additionalTxnFeeOfrd'],
      additionalTxnFeePub: json['additionalTxnFeePub'],
      airTransFee: json['airTransFee'],
      transactionFee: json['transactionFee'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'baseFare': baseFare,
      'tax': tax,
      'yqTax': yqTax,
      'additionalTxnFeeOfrd': additionalTxnFeeOfrd,
      'additionalTxnFeePub': additionalTxnFeePub,
      'airTransFee': airTransFee,
      'transactionFee': transactionFee,
    };
  }
}
