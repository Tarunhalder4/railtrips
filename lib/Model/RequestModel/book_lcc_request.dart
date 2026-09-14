import 'package:makeyourtripapp/Model/ResponseModel/ssr_response.dart';

class BookRequestWrapper {
  final BookLCCRequest bookRequest;

  BookRequestWrapper({required this.bookRequest});

  Map<String, dynamic> toJson() {
    return {
      "bookRequest": bookRequest.toJson(),
    };
  }
}

class BookLCCRequest {
  final String agentId;
  final String traceId;
  final String resultIndex;
  final String airlineCode;
  final bool domestic;
  final String origin;
  final String destination;
  final String journeyDate;
  final bool isPriceChangeAccepted;
  final List<Passenger> passengers;
  final bool isLCC; // To determine booking method (Book vs Ticket)
  final String responseType;

  // // Additional fields for comprehensive booking (API Documentation Compliant)
  // final String? returnDate; // For return flights
  // final String? returnResultIndex; // For return flights
  // final bool isReturnFlight;
  // final String? specialReturnResultIndex; // For LCC special return flights
  // final String? validatingAirlineCode;
  // final String? fareType; // RegularFare, SpecialFare, etc.
  // final bool isLCC; // To determine booking method (Book vs Ticket)
  // final String? bookingType; // "Book" for Non-LCC, "Ticket" for LCC
  //
  // // API Documentation Required Fields
  // final String? lastTicketDate; // From FareQuote response
  // final String? ticketAdvisory; // From FareQuote response
  // final bool isRefundable; // From FareQuote response
  // final bool isPanRequiredAtBook; // From FareQuote response
  // final bool isPanRequiredAtTicket; // From FareQuote response
  // final bool isPassportRequiredAtBook; // From FareQuote response
  // final bool isPassportRequiredAtTicket; // From FareQuote response
  // final bool isGstMandatory; // From FareQuote response
  // final bool isPassportFullDetailRequiredAtBook; // From FareQuote response
  // final String? airlineRemark; // From FareQuote response
  // final String? resultFareType; // From FareQuote response
  // final String? source; // From FareQuote response

  // Multi-way flight support
  // final List<String>? multiwayResultIndexes; // For multiway flights
  // final List<String>? multiwayDates; // For multiway flights
  // final List<String>? multiwayOrigins; // For multiway flights
  // final List<String>? multiwayDestinations; // For multiway flights
  //
  // // Calendar fare support
  // final bool isCalendarFare; // For calendar fare bookings
  // final String? calendarFareDate; // Specific date for calendar fare
  //
  // // Advance search support
  // final bool isAdvanceSearch; // For advance search bookings
  // final String? priceRBD; // Price RBD for advance search
  //
  // // SSR support
  // final bool hasSSR; // Whether SSR is included
  // final String? ssrTraceId; // Trace ID for SSR call

  BookLCCRequest({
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
    required this.responseType,
    this.isLCC = true, // Default to LCC
    // this.returnDate,
    // this.returnResultIndex,
    // this.isReturnFlight = false,
    // this.specialReturnResultIndex,
    // this.validatingAirlineCode,
    // this.fareType,
    // this.isLCC = true,
    // this.bookingType,
    // this.lastTicketDate,
    // this.ticketAdvisory,
    // this.isRefundable = false,
    // this.isPanRequiredAtBook = false,
    // this.isPanRequiredAtTicket = false,
    // this.isPassportRequiredAtBook = false,
    // this.isPassportRequiredAtTicket = false,
    // this.isGstMandatory = false,
    // this.isPassportFullDetailRequiredAtBook = false,
    // this.airlineRemark,
    // this.resultFareType,
    // this.source,
    // this.multiwayResultIndexes,
    // this.multiwayDates,
    // this.multiwayOrigins,
    // this.multiwayDestinations,
    // this.isCalendarFare = false,
    // this.calendarFareDate,
    // this.isAdvanceSearch = false,
    // this.priceRBD,
    // this.hasSSR = false,
    // this.ssrTraceId,
  });

  factory BookLCCRequest.fromJson(Map<String, dynamic> json) {
    return BookLCCRequest(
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
          .map((e) => Passenger.fromJson(e))
          .toList(),
      isLCC: json['isLCC'] ?? true,
      responseType: json['responseType'],
      // // Additional fields for comprehensive booking (API Documentation Compliant)
      // returnDate: json['returnDate'],
      // returnResultIndex: json['returnResultIndex'],
      // isReturnFlight: json['isReturnFlight'] ?? false,
      // specialReturnResultIndex: json['specialReturnResultIndex'],
      // validatingAirlineCode: json['validatingAirlineCode'],
      // fareType: json['fareType'],
      // isLCC: json['isLCC'] ?? true,
      // bookingType: json['bookingType'],
      // lastTicketDate: json['lastTicketDate'],
      // ticketAdvisory: json['ticketAdvisory'],
      // isRefundable: json['isRefundable'] ?? false,
      // isPanRequiredAtBook: json['isPanRequiredAtBook'] ?? false,
      // isPanRequiredAtTicket: json['isPanRequiredAtTicket'] ?? false,
      // isPassportRequiredAtBook: json['isPassportRequiredAtBook'] ?? false,
      // isPassportRequiredAtTicket: json['isPassportRequiredAtTicket'] ?? false,
      // isGstMandatory: json['isGstMandatory'] ?? false,
      // isPassportFullDetailRequiredAtBook:
      //     json['isPassportFullDetailRequiredAtBook'] ?? false,
      // airlineRemark: json['airlineRemark'],
      // resultFareType: json['resultFareType'],
      // source: json['source'],
      // multiwayResultIndexes: json['multiwayResultIndexes'] != null
      //     ? List<String>.from(json['multiwayResultIndexes'])
      //     : null,
      // multiwayDates: json['multiwayDates'] != null
      //     ? List<String>.from(json['multiwayDates'])
      //     : null,
      // multiwayOrigins: json['multiwayOrigins'] != null
      //     ? List<String>.from(json['multiwayOrigins'])
      //     : null,
      // multiwayDestinations: json['multiwayDestinations'] != null
      //     ? List<String>.from(json['multiwayDestinations'])
      //     : null,
      // isCalendarFare: json['isCalendarFare'] ?? false,
      // calendarFareDate: json['calendarFareDate'],
      // isAdvanceSearch: json['isAdvanceSearch'] ?? false,
      // priceRBD: json['priceRBD'],
      // hasSSR: json['hasSSR'] ?? false,
      // ssrTraceId: json['ssrTraceId'],
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {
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
      'responseType': responseType,
    };

    // // Add optional fields only if they have values
    // if (returnDate != null) json['returnDate'] = returnDate;
    // if (returnResultIndex != null)
    //   json['returnResultIndex'] = returnResultIndex;
    // json['isReturnFlight'] = isReturnFlight; // Always include
    // if (specialReturnResultIndex != null)
    //   json['specialReturnResultIndex'] = specialReturnResultIndex;
    // if (validatingAirlineCode != null)
    //   json['validatingAirlineCode'] = validatingAirlineCode;
    // if (fareType != null) json['fareType'] = fareType;
    // json['isLCC'] = isLCC; // Always include isLCC field
    // if (bookingType != null) json['bookingType'] = bookingType;
    // if (lastTicketDate != null) json['lastTicketDate'] = lastTicketDate;
    // if (ticketAdvisory != null) json['ticketAdvisory'] = ticketAdvisory;
    // json['isRefundable'] = isRefundable; // Always include
    // json['isPanRequiredAtBook'] = isPanRequiredAtBook; // Always include
    // json['isPanRequiredAtTicket'] = isPanRequiredAtTicket; // Always include
    // json['isPassportRequiredAtBook'] =
    //     isPassportRequiredAtBook; // Always include
    // json['isPassportRequiredAtTicket'] =
    //     isPassportRequiredAtTicket; // Always include
    // json['isGstMandatory'] = isGstMandatory; // Always include
    // json['isPassportFullDetailRequiredAtBook'] =
    //     isPassportFullDetailRequiredAtBook; // Always include
    // if (airlineRemark != null) json['airlineRemark'] = airlineRemark;
    // if (resultFareType != null) json['resultFareType'] = resultFareType;
    // if (source != null) json['source'] = source;
    // if (multiwayResultIndexes != null)
    //   json['multiwayResultIndexes'] = multiwayResultIndexes;
    // if (multiwayDates != null) json['multiwayDates'] = multiwayDates;
    // if (multiwayOrigins != null) json['multiwayOrigins'] = multiwayOrigins;
    // if (multiwayDestinations != null)
    //   json['multiwayDestinations'] = multiwayDestinations;
    // json['isCalendarFare'] = isCalendarFare; // Always include
    // if (calendarFareDate != null) json['calendarFareDate'] = calendarFareDate;
    // json['isAdvanceSearch'] = isAdvanceSearch; // Always include
    // if (priceRBD != null) json['priceRBD'] = priceRBD;
    // json['hasSSR'] = hasSSR; // Always include
    // if (ssrTraceId != null) json['ssrTraceId'] = ssrTraceId;

    return json;
  }

  // Helper method to determine booking method (API Documentation Compliant)
  // String getBookingMethod() {
  //   // API Rule: Book and ticket method should be called only for Non-LCC airlines
  //   // API Rule: Ticket method is only called for LCC airlines
  //   return isLCC ? "Ticket" : "Book";
  // }
  //
  // // Helper method to get result index for booking
  // String getBookingResultIndex() {
  //   if (isReturnFlight && specialReturnResultIndex != null) {
  //     return specialReturnResultIndex!;
  //   }
  //   return resultIndex;
  // }
  //
  // // Helper method to check if this is a multiway flight
  // bool get isMultiwayFlight =>
  //     multiwayResultIndexes != null && multiwayResultIndexes!.isNotEmpty;
  //
  // // Helper method to check if this is a calendar fare booking
  // bool get isCalendarFareBooking => isCalendarFare && calendarFareDate != null;
  //
  // // Helper method to check if this is an advance search booking
  // bool get isAdvanceSearchBooking => isAdvanceSearch && priceRBD != null;
  //
  // // Helper method to get all result indexes (for multiway flights)
  // List<String> getAllResultIndexes() {
  //   List<String> indexes = [resultIndex];
  //   if (returnResultIndex != null) indexes.add(returnResultIndex!);
  //   if (multiwayResultIndexes != null) indexes.addAll(multiwayResultIndexes!);
  //   return indexes;
  // }

  // Helper method to validate booking request according to API rules
//   List<String> validateBookingRequest() {
//     List<String> errors = [];
//
//     // Basic validation
//     if (agentId.isEmpty) errors.add("Agent ID is required");
//     if (traceId.isEmpty) errors.add("Trace ID is required");
//     if (resultIndex.isEmpty) errors.add("Result Index is required");
//     if (airlineCode.isEmpty) errors.add("Airline Code is required");
//     if (origin.isEmpty) errors.add("Origin is required");
//     if (destination.isEmpty) errors.add("Destination is required");
//     if (journeyDate.isEmpty) errors.add("Journey Date is required");
//     if (passengers.isEmpty) errors.add("At least one passenger is required");
//
//     // Validate each passenger
//     for (int i = 0; i < passengers.length; i++) {
//       Passenger passenger = passengers[i];
//
//       // Check for required passenger information
//       if (passenger.firstName.isEmpty) {
//         errors.add("Passenger ${i + 1}: First name is required");
//       }
//       if (passenger.lastName.isEmpty) {
//         errors.add("Passenger ${i + 1}: Last name is required");
//       }
//       if (passenger.dateOfBirth.isEmpty) {
//         errors.add("Passenger ${i + 1}: Date of birth is required");
//       }
//       if (passenger.gender.isEmpty) {
//         errors.add("Passenger ${i + 1}: Gender is required");
//       }
//
//       // Check contact information for lead passenger
//       if (passenger.isLeadPax == "true") {
//         if (passenger.contactNo.isEmpty) {
//           errors.add("Lead passenger: Contact number is required");
//         }
//         if (passenger.email.isEmpty) {
//           errors.add("Lead passenger: Email is required");
//         }
//       }
//
//       // API Rule: Passport details are mandatory for international journeys
//       if (!domestic) {
//         if (passenger.passportNumber == null ||
//             passenger.passportNumber!.isEmpty) {
//           errors.add(
//               "Passenger ${i + 1}: Passport Number is required for international flights");
//         }
//         if (passenger.passportExpiryDate == null ||
//             passenger.passportExpiryDate!.isEmpty) {
//           errors.add(
//               "Passenger ${i + 1}: Passport Expiry Date is required for international flights");
//         }
//         if (passenger.passportIssuingCountry == null ||
//             passenger.passportIssuingCountry!.isEmpty) {
//           errors.add(
//               "Passenger ${i + 1}: Passport Issuing Country is required for international flights");
//         }
//       }
//
//       // API Rule: PAN details are required if IsPanRequiredAtBook is true
//       if (isPanRequiredAtBook && passenger.isLeadPax == "true") {
//         if (passenger.panNumber == null || passenger.panNumber!.isEmpty) {
//           errors.add("Lead passenger: PAN Number is required");
//         }
//       }
//
//       // API Rule: Passport details are required if IsPassportRequiredAtBook is true
//       if (isPassportRequiredAtBook && passenger.isLeadPax == "true") {
//         if (passenger.passportNumber == null ||
//             passenger.passportNumber!.isEmpty) {
//           errors.add("Lead passenger: Passport Number is required");
//         }
//         if (passenger.passportExpiryDate == null ||
//             passenger.passportExpiryDate!.isEmpty) {
//           errors.add("Lead passenger: Passport Expiry Date is required");
//         }
//         if (passenger.passportIssuingCountry == null ||
//             passenger.passportIssuingCountry!.isEmpty) {
//           errors.add("Lead passenger: Passport Issuing Country is required");
//         }
//       }
//
//       // API Rule: Baggage and seat cannot be taken for infant passengers
//       if (passenger.paxType == 'INF') {
//         if (passenger.baggage != null && passenger.baggage!.isNotEmpty) {
//           errors.add(
//               "Passenger ${i + 1}: Baggage cannot be taken for infant passengers");
//         }
//         if (passenger.seat != null && passenger.seat!.isNotEmpty) {
//           errors.add(
//               "Passenger ${i + 1}: Seat cannot be taken for infant passengers");
//         }
//       }
//     }
//
//     // API Rule: GST details are required if IsGSTMandatory is true
//     if (isGstMandatory) {
//       bool hasGstDetails = false;
//       for (Passenger passenger in passengers) {
//         if (passenger.isLeadPax == "true" &&
//             passenger.gstNumber != null &&
//             passenger.gstNumber!.isNotEmpty) {
//           hasGstDetails = true;
//           break;
//         }
//       }
//       if (!hasGstDetails) {
//         errors.add(
//             "GST details are required for lead passenger when IsGSTMandatory is true");
//       }
//     }
//
//     // API Rule: SSR must be called before ticketing
//     if (hasSSR && ssrTraceId == null) {
//       errors.add("SSR Trace ID is required when SSR is included");
//     }
//
//     return errors;
//   }
}

class BookNonLCCRequest {
  final String agentId;
  final String traceId;
  final String resultIndex;
  final String airlineCode;
  final bool domestic;
  final String origin;
  final String destination;
  final String journeyDate;
  final bool isPriceChangeAccepted;
  final List<NonLccPassenger> passengers;
  final String responseType;

  BookNonLCCRequest({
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
    required this.responseType,
  });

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
      'responseType': responseType,
    };
  }
}

class SimpleSsr {
  final String code;
  final String description;

  SimpleSsr({required this.code, required this.description});

  factory SimpleSsr.fromJson(Map<String, dynamic> json) {
    return SimpleSsr(
      code: json['code'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'description': description,
    };
  }
}

class NonLccPassenger {
  final String paxType;
  final String title;
  final String firstName;
  final String lastName;
  final String dateOfBirth;
  final String gender;
  final Fare fare;
  final List<SimpleSsr>? meal;
  final List<SimpleSsr>? seat;
  final String? passportNo;
  final String? passportExpiry;
  final String addressLine1;
  final String? addressLine2;
  final String? city;
  final String countryCode;
  final String nationality;
  final String cellCountryCode;
  final String contactNo;
  final String email;
  final bool isLeadPax;
  final String? ffAirlineCode;
  final String? ffNumber;
  final String? gstNumber;
  final String? gstCompanyName;
  final String? gstCompanyEmail;
  final String? gstCompanyContactNumber;
  final String? gstCompanyAddress;

  NonLccPassenger({
    required this.paxType,
    required this.title,
    required this.firstName,
    required this.lastName,
    required this.dateOfBirth,
    required this.gender,
    required this.fare,
    this.meal,
    this.seat,
    this.passportNo,
    this.passportExpiry,
    required this.addressLine1,
    this.addressLine2,
    this.city,
    required this.countryCode,
    required this.nationality,
    required this.cellCountryCode,
    required this.contactNo,
    required this.email,
    required this.isLeadPax,
    this.ffAirlineCode,
    this.ffNumber,
    this.gstNumber,
    this.gstCompanyName,
    this.gstCompanyEmail,
    this.gstCompanyContactNumber,
    this.gstCompanyAddress,
  });

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'paxType': paxType,
      'title': title,
      'firstName': firstName,
      'lastName': lastName,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
      'fare': fare.toJson(),
      'addressLine1': addressLine1,
      if (addressLine2 != null) 'addressLine2': addressLine2,
      if (city != null) 'city': city,
      'countryCode': countryCode,
      'nationality': nationality,
      'cellCountryCode': cellCountryCode,
      'contactNo': contactNo,
      'email': email,
      'isLeadPax': isLeadPax,
    };

    if (meal != null && meal!.isNotEmpty) {
      json['meal'] = meal!.map((e) => e.toJson()).toList();
    }
    if (seat != null && seat!.isNotEmpty) {
      json['seat'] = seat!.map((e) => e.toJson()).toList();
    }
    if (passportNo != null) json['passportNo'] = passportNo;
    if (passportExpiry != null) json['passportExpiry'] = passportExpiry;
    if (ffAirlineCode != null) json['ffAirlineCode'] = ffAirlineCode;
    if (ffNumber != null) json['ffNumber'] = ffNumber;
    if (gstNumber != null) json['gstNumber'] = gstNumber;
    if (gstCompanyName != null) json['gstCompanyName'] = gstCompanyName;
    if (gstCompanyEmail != null) json['gstCompanyEmail'] = gstCompanyEmail;
    if (gstCompanyContactNumber != null) {
      json['gstCompanyContactNumber'] = gstCompanyContactNumber;
    }
    if (gstCompanyAddress != null) {
      json['gstCompanyAddress'] = gstCompanyAddress;
    }

    return json;
  }
}

class SeatDynamicRequest {
  final String? airlineCode;
  final String? flightNumber;
  final String? craftType;
  final String? origin;
  final String? destination;
  final int? availablityType;
  final int? description;
  final String? code;
  final String? rowNo;
  final String? seatNo;
  final int? seatType;
  final int? seatWayType;
  final int? compartment;
  final int? deck;
  final String? currency;
  final num? price;

  SeatDynamicRequest({
    this.airlineCode,
    this.flightNumber,
    this.craftType,
    this.origin,
    this.destination,
    this.availablityType,
    this.description,
    this.code,
    this.rowNo,
    this.seatNo,
    this.seatType,
    this.seatWayType,
    this.compartment,
    this.deck,
    this.currency,
    this.price,
  });

  factory SeatDynamicRequest.fromSeat(Seat seat) {
    return SeatDynamicRequest(
      airlineCode: seat.airlineCode,
      flightNumber: seat.flightNumber,
      craftType: seat.craftType,
      origin: seat.origin,
      destination: seat.destination,
      availablityType: seat.availablityType,
      description: seat.description,
      code: seat.code,
      rowNo: seat.rowNo,
      seatNo: seat.seatNo,
      seatType: seat.seatType,
      seatWayType: seat.seatWayType,
      compartment: seat.compartment,
      deck: seat.deck,
      currency: seat.currency,
      price: seat.price,
    );
  }

  factory SeatDynamicRequest.fromJson(Map<String, dynamic> json) {
    return SeatDynamicRequest(
      airlineCode: json['airlineCode'] ?? json['AirlineCode'],
      flightNumber: json['flightNumber'] ?? json['FlightNumber'],
      craftType: json['craftType'] ?? json['CraftType'],
      origin: json['origin'] ?? json['Origin'],
      destination: json['destination'] ?? json['Destination'],
      availablityType:
          json['availablityType'] ?? json['AvailablityType'],
      description: json['description'] ?? json['Description'],
      code: json['code'] ?? json['Code'],
      rowNo: json['rowNo'] ?? json['RowNo'],
      seatNo: json['seatNo'] ?? json['SeatNo'],
      seatType: json['seatType'] ?? json['SeatType'],
      seatWayType: json['seatWayType'] ?? json['SeatWayType'],
      compartment: json['compartment'] ?? json['Compartment'],
      deck: json['deck'] ?? json['Deck'],
      currency: json['currency'] ?? json['Currency'],
      price: json['price'] ?? json['Price'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'airlineCode': airlineCode,
      'flightNumber': flightNumber,
      'craftType': craftType,
      'origin': origin,
      'destination': destination,
      'availablityType': availablityType,
      'description': description,
      'code': code,
      'rowNo': rowNo,
      'seatNo': seatNo,
      'seatType': seatType,
      'seatWayType': seatWayType,
      'compartment': compartment,
      'deck': deck,
      'currency': currency,
      'price': price,
    };
  }
}

class Passenger {
  String paxType; // ADT, CHD, INF
  final String title; // Mr, Mrs, Ms, Master, Miss
  final String firstName;
  final String lastName;
  final String dateOfBirth;
  final String gender; // M, F
  final Fare fare;

  bool isChecked; // For selection state

  // SSR Fields
  List<BaggageModel>? baggage;
  List<MealDynamicModel>? mealDynamic; // For LCC flights
  List<SeatDynamicRequest>? seatDynamic;
  //List<MealDynamicReq>? meal; // For Non-LCC flights

  // Contact Information
  final String addressLine1;
  final String? addressLine2;
  final String? city;
  final String countryCode;
  final String nationality;
  final String cellCountryCode;
  final String contactNo;
  final String email;
  final bool isLeadPax; // Y, N

  // Additional fields for comprehensive booking
  final String? passportNumber;
  final String? passportExpiryDate;
  final String? passportIssuingCountry;
  final String? passportNo;
  final String? passportIssue;
  final String? passportExpiry;
  final String? panNumber;
  final String? gstNumber;
  final String? gstCompanyName;
  final String? gstCompanyEmail;
  final String? gstCompanyContactNumber;
  final String? gstCompanyAddress;
  final String? gstCompanyCity;
  final String? gstCompanyState;
  final String? gstCompanyPincode;
  final String? mealPreference; // For Non-LCC flights
  final String? seatPreference; // For Non-LCC flights
  final String? specialRequest;
  final String? frequentFlyerNumber;
  final String? frequentFlyerAirline;

  Passenger({
    required this.paxType,
    required this.title,
    required this.firstName,
    required this.lastName,
    required this.dateOfBirth,
    required this.gender,
    required this.fare,
    this.isChecked = false,
    this.baggage,
    this.mealDynamic,
    this.seatDynamic,
    // this.meal,
    required this.addressLine1,
    this.addressLine2,
    this.city,
    required this.countryCode,
    required this.nationality,
    required this.cellCountryCode,
    required this.contactNo,
    required this.email,
    required this.isLeadPax,
    this.passportNumber,
    this.passportExpiryDate,
    this.passportIssuingCountry,
    this.passportNo,
    this.passportIssue,
    this.passportExpiry,
    this.panNumber,
    this.gstNumber,
    this.gstCompanyName,
    this.gstCompanyEmail,
    this.gstCompanyContactNumber,
    this.gstCompanyAddress,
    this.gstCompanyCity,
    this.gstCompanyState,
    this.gstCompanyPincode,
    this.mealPreference,
    this.seatPreference,
    this.specialRequest,
    this.frequentFlyerNumber,
    this.frequentFlyerAirline,
  });

  factory Passenger.fromJson(Map<String, dynamic> json) {
    return Passenger(
      paxType: json['paxType'],
      title: json['title'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      dateOfBirth: json['dateOfBirth'],
      gender: json['gender'],
      fare: Fare.fromJson(json['fare']),
      isChecked: json['isChecked'] ?? false,
      // baggage: json['baggage'],
      // mealDynamic: json['mealDynamic'] != null
      //     ? List<MealDynamicModel>.from(json['mealDynamic'])
      //     : null,
      // meal: json['meal'] != null
      //     ? List<MealDynamicModel>.from(json['meal'])
      //     : null,
      baggage: (json['baggage'] as List<dynamic>?)
          ?.map((b) => BaggageModel.fromJson(b))
          .toList(),
      mealDynamic: (json['mealDynamic'] as List<dynamic>?)
          ?.map((m) => MealDynamicModel.fromJson(m))
          .toList(),
      seatDynamic: (json['seatDynamic'] as List<dynamic>?)
          ?.map((m) => SeatDynamicRequest.fromJson(m))
          .toList(),

      // passengers: (json['passengers'] as List<dynamic>)
      //     .map((e) => Passenger.fromJson(e))
      //     .toList(),

      // meal: (json['meal'] as List<dynamic>?)
      //     ?.map((m) => MealDynamicReq.fromJson(m))
      //     .toList(),
     // seatDynamic: json['seatDynamic'],
      addressLine1: json['addressLine1'],
      addressLine2: json['addressLine2'],
      city: json['city'],
      countryCode: json['countryCode'],
      nationality: json['nationality'],
      cellCountryCode: json['cellCountryCode'],
      contactNo: json['contactNo'],
      email: json['email'],
      isLeadPax: json['isLeadPax'],
      passportNumber: json['passportNumber'],
      passportExpiryDate: json['passportExpiryDate'],
      passportIssuingCountry: json['passportIssuingCountry'],
      passportNo: json['passportNo'],
      passportIssue: json['passportIssue'],
      passportExpiry: json['passportExpiry'],
      panNumber: json['panNumber'],
      gstNumber: json['gstNumber'],
      gstCompanyName: json['gstCompanyName'],
      gstCompanyEmail: json['gstCompanyEmail'],
      gstCompanyContactNumber: json['gstCompanyContactNumber'],
      gstCompanyAddress: json['gstCompanyAddress'],
      gstCompanyCity: json['gstCompanyCity'],
      gstCompanyState: json['gstCompanyState'],
      gstCompanyPincode: json['gstCompanyPincode'],
      mealPreference: json['mealPreference'],
      seatPreference: json['seatPreference'],
      specialRequest: json['specialRequest'],
      frequentFlyerNumber:
          json['ffNumber'] ?? json['frequentFlyerNumber'],
      frequentFlyerAirline:
          json['ffAirlineCode'] ?? json['frequentFlyerAirline'],
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {
      'paxType': paxType,
      'title': title,
      'firstName': firstName,
      'lastName': lastName,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
      'fare': fare.toJson(),
      'addressLine1': addressLine1,
      if (addressLine2 != null) 'addressLine2': addressLine2,
      if (city != null) 'city': city,
      'countryCode': countryCode,
      'nationality': nationality,
      'cellCountryCode': cellCountryCode,
      'contactNo': contactNo,
      'email': email,
      'isLeadPax': isLeadPax,
    };

    // LCC flights: Use SeatDynamic, MealDynamic, Baggage nodes
    if (canHaveBaggage && baggage != null && baggage!.isNotEmpty) {
      json['baggage'] = baggage!.map((e) => e.toJson()).toList();
    }

    if (mealDynamic != null && mealDynamic!.isNotEmpty) {
      json['mealDynamic'] = mealDynamic!.map((e) => e.toJson()).toList();
    }

    if (canHaveSeatSelection &&
        seatDynamic != null &&
        seatDynamic!.isNotEmpty) {
      json['seatDynamic'] = seatDynamic!.map((e) => e.toJson()).toList();
    }

    // Add other optional fields only if they have values
    final resolvedPassportNo = passportNo ?? passportNumber;
    final resolvedPassportIssue = passportIssue ?? passportIssuingCountry;
    final resolvedPassportExpiry = passportExpiry ?? passportExpiryDate;
    if (resolvedPassportNo != null) json['passportNo'] = resolvedPassportNo;
    if (resolvedPassportIssue != null)
      json['passportIssue'] = resolvedPassportIssue;
    if (resolvedPassportExpiry != null)
      json['passportExpiry'] = resolvedPassportExpiry;
    if (panNumber != null) json['panNumber'] = panNumber;
    if (gstNumber != null) json['gstNumber'] = gstNumber;
    if (gstCompanyName != null) json['gstCompanyName'] = gstCompanyName;
    if (gstCompanyEmail != null) json['gstCompanyEmail'] = gstCompanyEmail;
    if (gstCompanyContactNumber != null)
      json['gstCompanyContactNumber'] = gstCompanyContactNumber;
    if (gstCompanyAddress != null)
      json['gstCompanyAddress'] = gstCompanyAddress;
    if (gstCompanyCity != null) json['gstCompanyCity'] = gstCompanyCity;
    if (gstCompanyState != null) json['gstCompanyState'] = gstCompanyState;
    if (gstCompanyPincode != null)
      json['gstCompanyPincode'] = gstCompanyPincode;
    if (specialRequest != null) json['specialRequest'] = specialRequest;
    if (frequentFlyerAirline != null)
      json['ffAirlineCode'] = frequentFlyerAirline;
    if (frequentFlyerNumber != null) json['ffNumber'] = frequentFlyerNumber;

    return json;
  }

  // Helper method to check if passenger is infant
  bool get isInfant => paxType == '3';

  // Helper method to check if passenger is child
  bool get isChild => paxType == '2';

  // Helper method to check if passenger is adult
  bool get isAdult => paxType == '1';

  // Helper method to check if passenger can have baggage (not infant)
  bool get canHaveBaggage => !isInfant;

  // Helper method to check if passenger can have seat selection (not infant)
  bool get canHaveSeatSelection => !isInfant;

  // Helper method to get full name
  String get fullName => '$firstName $lastName';

  // Helper method to check if passport is required (for international flights)
  bool isPassportRequired(bool isDomestic) {
    return !isDomestic && (passportNumber == null || passportNumber!.isEmpty);
  }

  // Helper method to check if GST is required
  bool isGSTRequired() {
    return gstNumber != null && gstNumber!.isNotEmpty;
  }

  // // Helper method to create Passenger from Map for backward compatibility
  // static Passenger fromMap(Map<String, dynamic> map, Fare fare) {
  //   return Passenger(
  //     paxType: map['passengerType'] ?? "",
  //     title: map['title'] ?? "MR",
  //     firstName: map['firstName'] ?? "",
  //     lastName: map['lastName'] ?? "",
  //     dateOfBirth: map['dateOfBirth'] ?? "",
  //     gender: map['isMale'] == "Male" ? "1" : "2",
  //     fare: fare,
  //     isChecked: map['isChecked'] ?? false,
  //     baggage: map['baggage'],
  //     seat: map['seat'],
  //     addressLine1: map['addressLine1'] ?? "",
  //     countryCode: map['countryCode'] ?? "IN",
  //     nationality: map['nationality'] ?? "India",
  //     cellCountryCode: map['cellCountryCode'] ?? "+91",
  //     contactNo: map['contactNo'] ?? "0000000000",
  //     email: map['email'] ?? "test@example.com",
  //     isLeadPax: map['isLeadPax']?.toString() ?? "false",
  //     passportNumber: map['passportNumber'],
  //     passportExpiryDate: map['passportExpiryDate'],
  //     passportIssuingCountry: map['passportIssuingCountry'],
  //     panNumber: map['panNumber'],
  //     gstNumber: map['gstNumber'],
  //     gstCompanyName: map['gstCompanyName'],
  //     gstCompanyAddress: map['gstCompanyAddress'],
  //     gstCompanyCity: map['gstCompanyCity'],
  //     gstCompanyState: map['gstCompanyState'],
  //     gstCompanyPincode: map['gstCompanyPincode'],
  //     mealPreference: map['mealPreference'],
  //     seatPreference: map['seatPreference'],
  //     specialRequest: map['specialRequest'],
  //     frequentFlyerNumber: map['frequentFlyerNumber'],
  //     frequentFlyerAirline: map['frequentFlyerAirline'],
  //   );
  // }
  //
  // // Helper method to convert Passenger to Map for backward compatibility
  // Map<String, dynamic> toMap() {
  //   return {
  //     'passengerType': paxType,
  //     'title': title,
  //     'firstName': firstName,
  //     'lastName': lastName,
  //     'dateOfBirth': dateOfBirth,
  //     'isMale': gender == 'M' ? '1' : '2',
  //     'contactNo': contactNo,
  //     'email': email,
  //     'isLeadPax': isLeadPax,
  //     'isChecked': isChecked,
  //     'passportNumber': passportNumber,
  //     'passportExpiryDate': passportExpiryDate,
  //     'passportIssuingCountry': passportIssuingCountry,
  //     'panNumber': panNumber,
  //     'gstNumber': gstNumber,
  //     'baggage': baggage,
  //    // 'seat': seat,
  //     'addressLine1': addressLine1,
  //     'countryCode': countryCode,
  //     'nationality': nationality,
  //     'cellCountryCode': cellCountryCode,
  //   };
  // }
}

class Fare {
  final num baseFare;
  final num tax;
  final num yqTax;
  final int additionalTxnFeeOfrd;
  final int additionalTxnFeePub;
  final int airTransFee;
  final int transactionFee;

  // Additional fare components based on API documentation
  // final num? serviceFee;
  // final num? otherCharges;
  // final num? commission;
  // final num? incentive;
  // final num? plb;
  // final num? tds;
  // final num? gst;
  // final num? igstAmount;
  // final num? cgstAmount;
  // final num? sgstAmount;
  // final num? cessAmount;
  // final num? publishedFare;
  // final num? offeredFare;
  // final num? netPayable;

  Fare({
    required this.baseFare,
    required this.tax,
    required this.yqTax,
    required this.additionalTxnFeeOfrd,
    required this.additionalTxnFeePub,
    required this.airTransFee,
    required this.transactionFee,
    // this.serviceFee,
    // this.otherCharges,
    // this.commission,
    // this.incentive,
    // this.plb,
    // this.tds,
    // this.gst,
    // this.igstAmount,
    // this.cgstAmount,
    // this.sgstAmount,
    // this.cessAmount,
    // this.publishedFare,
    // this.offeredFare,
    // this.netPayable,
  });

  factory Fare.fromJson(Map<String, dynamic> json) {
    return Fare(
      baseFare: json['baseFare'] ?? 0,
      tax: json['tax'] ?? 0,
      yqTax: json['yqTax'] ?? 0,
      additionalTxnFeeOfrd: json['additionalTxnFeeOfrd'] ?? 0,
      additionalTxnFeePub: json['additionalTxnFeePub'] ?? 0,
      airTransFee: json['airTransFee'] ?? 0,
      transactionFee: json['transactionFee'] ?? 0,
      // serviceFee: json['serviceFee'],
      // otherCharges: json['otherCharges'],
      // commission: json['commission'],
      // incentive: json['incentive'],
      // plb: json['plb'],
      // tds: json['tds'],
      // gst: json['gst'],
      // igstAmount: json['igstAmount'],
      // cgstAmount: json['cgstAmount'],
      // sgstAmount: json['sgstAmount'],
      // cessAmount: json['cessAmount'],
      // publishedFare: json['publishedFare'],
      // offeredFare: json['offeredFare'],
      // netPayable: json['netPayable'],
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {
      'baseFare': baseFare,
      'tax': tax,
      'yqTax': yqTax,
      'additionalTxnFeeOfrd': additionalTxnFeeOfrd,
      'additionalTxnFeePub': additionalTxnFeePub,
      'airTransFee': airTransFee,
      'transactionFee': transactionFee,
    };

    // Add optional fields only if they have values
    // if (serviceFee != null) json['serviceFee'] = serviceFee;
    // if (otherCharges != null) json['otherCharges'] = otherCharges;
    // if (commission != null) json['commission'] = commission;
    // if (incentive != null) json['incentive'] = incentive;
    // if (plb != null) json['plb'] = plb;
    // if (tds != null) json['tds'] = tds;
    // if (gst != null) json['gst'] = gst;
    // if (igstAmount != null) json['igstAmount'] = igstAmount;
    // if (cgstAmount != null) json['cgstAmount'] = cgstAmount;
    // if (sgstAmount != null) json['sgstAmount'] = sgstAmount;
    // if (cessAmount != null) json['cessAmount'] = cessAmount;
    // if (publishedFare != null) json['publishedFare'] = publishedFare;
    // if (offeredFare != null) json['offeredFare'] = offeredFare;
    // if (netPayable != null) json['netPayable'] = netPayable;

    return json;
  }

  // // Helper method to calculate total fare
  // num get totalFare =>
  //     baseFare +
  //     tax +
  //     yqTax +
  //     additionalTxnFeePub +
  //     airTransFee +
  //     transactionFee;
  //
  // // Helper method to calculate published fare (as per API documentation)
  // num calculatePublishedFare() {
  //   return baseFare +
  //       tax +
  //       (otherCharges ?? 0) +
  //       (serviceFee ?? 0) +
  //       additionalTxnFeePub +
  //       airTransFee +
  //       (gst ?? 0) +
  //       (tds ?? 0);
  // }
  //
  // // Helper method to calculate offered fare (as per API documentation)
  // num calculateOfferedFare(num publishedFare) {
  //   return publishedFare -
  //       (commission ?? 0) -
  //       (plb ?? 0) -
  //       (incentive ?? 0) -
  //       (tds ?? 0);
  // }
  //
  // // Helper method to calculate net payable (as per API documentation)
  // num calculateNetPayable(num publishedFare) {
  //   return publishedFare -
  //       (commission ?? 0) -
  //       (incentive ?? 0) -
  //       (plb ?? 0) -
  //       additionalTxnFeeOfrd +
  //       (tds ?? 0) +
  //       (gst ?? 0);
  // }
}
