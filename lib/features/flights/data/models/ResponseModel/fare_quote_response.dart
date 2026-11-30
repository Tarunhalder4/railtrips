class FareQuoteResponse {
  final ResponseData response;

  FareQuoteResponse({required this.response});

  factory FareQuoteResponse.fromJson(Map<String, dynamic> json) {
    return FareQuoteResponse(
      response: ResponseData.fromJson(json['Response']),
    );
  }

  Map<String, dynamic> toJson() => {
        'Response': response.toJson(),
      };
}

int _asInt(dynamic value, [int fallback = 0]) {
  if (value is int) return value;
  if (value is double) return value.toInt();
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? fallback;
  return fallback;
}

double _asDouble(dynamic value, [double fallback = 0.0]) {
  if (value is double) return value;
  if (value is int) return value.toDouble();
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value) ?? fallback;
  return fallback;
}

class ResponseData {
  final ErrorData error;
  final dynamic flightDetailChangeInfo;
  final bool isPriceChanged;
  final List<dynamic> itineraryChangeList;
  final int responseStatus;
  final Results results;
  final String traceId;

  ResponseData({
    required this.error,
    required this.flightDetailChangeInfo,
    required this.isPriceChanged,
    required this.itineraryChangeList,
    required this.responseStatus,
    required this.results,
    required this.traceId,
  });

  factory ResponseData.fromJson(Map<String, dynamic> json) {
    return ResponseData(
      error: ErrorData.fromJson(json['Error']),
      flightDetailChangeInfo: json['FlightDetailChangeInfo'],
      isPriceChanged: json['IsPriceChanged'],
      itineraryChangeList: json['ItineraryChangeList'],
      responseStatus: json['ResponseStatus'],
      results: Results.fromJson(json['Results']),
      traceId: json['TraceId'],
    );
  }

  Map<String, dynamic> toJson() => {
        'Error': error.toJson(),
        'FlightDetailChangeInfo': flightDetailChangeInfo,
        'IsPriceChanged': isPriceChanged,
        'ItineraryChangeList': itineraryChangeList,
        'ResponseStatus': responseStatus,
        'Results': results.toJson(),
        'TraceId': traceId,
      };
}

class ErrorData {
  final int errorCode;
  final String errorMessage;

  ErrorData({required this.errorCode, required this.errorMessage});

  factory ErrorData.fromJson(Map<String, dynamic> json) {
    return ErrorData(
      errorCode: json['ErrorCode'],
      errorMessage: json['ErrorMessage'],
    );
  }

  Map<String, dynamic> toJson() => {
        'ErrorCode': errorCode,
        'ErrorMessage': errorMessage,
      };
}

class Results {
  final List<dynamic> fareInclusions;
  final String firstNameFormat;
  final bool isBookableIfSeatNotAvailable;
  final bool isExclusiveFare;
  final bool isFreeMealAvailable;
  final bool isHoldAllowedWithSSR;
  final bool isHoldMandatoryWithSSR;
  final String lastNameFormat;
  final RequiredFieldValidators requiredFieldValidators;
  final String resultIndex;
  final int source;
  final bool isLCC;
  final bool isRefundable;
  final bool isPanRequiredAtBook;
  final bool isPanRequiredAtTicket;
  final bool isPassportRequiredAtBook;
  final bool isPassportRequiredAtTicket;
  final bool gstAllowed;
  final bool isCouponAppilcable;
  final bool isGstMandatory;
  final String airlineRemark;
  final bool isPassportFullDetailRequiredAtBook;
  final String resultFareType;
  final Fare fare;
  final List<FareBreakdown> fareBreakdown;
  final List<List<Segment>> segments;
  final String lastTicketDate;
  final dynamic ticketAdvisory;
  final List<FareRule> fareRules;
  final String airlineCode;
  final List<List<MiniFareRule>> miniFareRules;
  final String validatingAirline;
  final FareClassification fareClassification;

  Results({
    required this.fareInclusions,
    required this.firstNameFormat,
    required this.isBookableIfSeatNotAvailable,
    required this.isExclusiveFare,
    required this.isFreeMealAvailable,
    required this.isHoldAllowedWithSSR,
    required this.isHoldMandatoryWithSSR,
    required this.lastNameFormat,
    required this.requiredFieldValidators,
    required this.resultIndex,
    required this.source,
    required this.isLCC,
    required this.isRefundable,
    required this.isPanRequiredAtBook,
    required this.isPanRequiredAtTicket,
    required this.isPassportRequiredAtBook,
    required this.isPassportRequiredAtTicket,
    required this.gstAllowed,
    required this.isCouponAppilcable,
    required this.isGstMandatory,
    required this.airlineRemark,
    required this.isPassportFullDetailRequiredAtBook,
    required this.resultFareType,
    required this.fare,
    required this.fareBreakdown,
    required this.segments,
    required this.lastTicketDate,
    required this.ticketAdvisory,
    required this.fareRules,
    required this.airlineCode,
    required this.miniFareRules,
    required this.validatingAirline,
    required this.fareClassification,
  });

  factory Results.fromJson(Map<String, dynamic> json) {
    return Results(
      fareInclusions: json['FareInclusions'] ?? [],
      firstNameFormat: json['FirstNameFormat']?.toString() ?? '',
      isBookableIfSeatNotAvailable:
          json['IsBookableIfSeatNotAvailable'] ?? false,
      isExclusiveFare: json['IsExclusiveFare'] ?? false,
      isFreeMealAvailable: json['IsFreeMealAvailable'] ?? false,
      isHoldAllowedWithSSR: json['IsHoldAllowedWithSSR'] ?? false,
      isHoldMandatoryWithSSR: json['IsHoldMandatoryWithSSR'] ?? false,
      lastNameFormat: json['LastNameFormat']?.toString() ?? '',
      requiredFieldValidators:
          RequiredFieldValidators.fromJson(json['RequiredFieldValidators']),
      resultIndex: json['ResultIndex']?.toString() ?? '',
      source: json['Source'] ?? 0,
      isLCC: json['IsLCC'] ?? false,
      isRefundable: json['IsRefundable'] ?? false,
      isPanRequiredAtBook: json['IsPanRequiredAtBook'] ?? false,
      isPanRequiredAtTicket: json['IsPanRequiredAtTicket'] ?? false,
      isPassportRequiredAtBook: json['IsPassportRequiredAtBook'] ?? false,
      isPassportRequiredAtTicket: json['IsPassportRequiredAtTicket'] ?? false,
      gstAllowed: json['GSTAllowed'] ?? false,
      isCouponAppilcable: json['IsCouponAppilcable'] ?? false,
      isGstMandatory: json['IsGSTMandatory'] ?? false,
      airlineRemark: json['AirlineRemark']?.toString() ?? '',
      isPassportFullDetailRequiredAtBook:
          json['IsPassportFullDetailRequiredAtBook'] ?? false,
      resultFareType: json['ResultFareType']?.toString() ?? '',
      fare: Fare.fromJson(json['Fare'] ?? {}),
      fareBreakdown: (json['FareBreakdown'] as List? ?? [])
          .map((e) => FareBreakdown.fromJson(e))
          .toList(),
      segments: (json['Segments'] as List? ?? [])
          .map(
              (list) => (list as List).map((e) => Segment.fromJson(e)).toList())
          .toList(),
      lastTicketDate: json['LastTicketDate']?.toString() ?? '',
      ticketAdvisory: json['TicketAdvisory'],
      fareRules: (json['FareRules'] as List? ?? [])
          .map((e) => FareRule.fromJson(e))
          .toList(),
      airlineCode: json['AirlineCode']?.toString() ?? '',
      miniFareRules: (json['MiniFareRules'] as List? ?? [])
          .map((list) =>
              (list as List).map((e) => MiniFareRule.fromJson(e)).toList())
          .toList(),
      validatingAirline: json['ValidatingAirline']?.toString() ?? '',
      fareClassification:
          FareClassification.fromJson(json['FareClassification'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
        'FareInclusions': fareInclusions,
        'FirstNameFormat': firstNameFormat,
        'IsBookableIfSeatNotAvailable': isBookableIfSeatNotAvailable,
        'IsExclusiveFare': isExclusiveFare,
        'IsFreeMealAvailable': isFreeMealAvailable,
        'IsHoldAllowedWithSSR': isHoldAllowedWithSSR,
        'IsHoldMandatoryWithSSR': isHoldMandatoryWithSSR,
        'LastNameFormat': lastNameFormat,
        'RequiredFieldValidators': requiredFieldValidators.toJson(),
        'ResultIndex': resultIndex,
        'Source': source,
        'IsLCC': isLCC,
        'IsRefundable': isRefundable,
        'IsPanRequiredAtBook': isPanRequiredAtBook,
        'IsPanRequiredAtTicket': isPanRequiredAtTicket,
        'IsPassportRequiredAtBook': isPassportRequiredAtBook,
        'IsPassportRequiredAtTicket': isPassportRequiredAtTicket,
        'GSTAllowed': gstAllowed,
        'IsCouponAppilcable': isCouponAppilcable,
        'IsGSTMandatory': isGstMandatory,
        'AirlineRemark': airlineRemark,
        'IsPassportFullDetailRequiredAtBook':
            isPassportFullDetailRequiredAtBook,
        'ResultFareType': resultFareType,
        'Fare': fare.toJson(),
        'FareBreakdown': fareBreakdown.map((e) => e.toJson()).toList(),
        'Segments': segments
            .map((list) => list.map((e) => e.toJson()).toList())
            .toList(),
        'LastTicketDate': lastTicketDate,
        'TicketAdvisory': ticketAdvisory,
        'FareRules': fareRules.map((e) => e.toJson()).toList(),
        'AirlineCode': airlineCode,
        'MiniFareRules': miniFareRules
            .map((list) => list.map((e) => e.toJson()).toList())
            .toList(),
        'ValidatingAirline': validatingAirline,
        'FareClassification': fareClassification.toJson(),
      };
}

// Required Field Validators
class RequiredFieldValidators {
  final bool isPanRequired;
  final bool isPassportRequired;
  final bool isDateOfBirthRequired;
  final bool isGenderRequired;
  final bool isMealRequired;
  final bool isSeatRequired;

  RequiredFieldValidators({
    required this.isPanRequired,
    required this.isPassportRequired,
    required this.isDateOfBirthRequired,
    required this.isGenderRequired,
    required this.isMealRequired,
    required this.isSeatRequired,
  });

  factory RequiredFieldValidators.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return RequiredFieldValidators(
        isPanRequired: false,
        isPassportRequired: false,
        isDateOfBirthRequired: false,
        isGenderRequired: false,
        isMealRequired: false,
        isSeatRequired: false,
      );
    }
    return RequiredFieldValidators(
      isPanRequired: json['IsPanRequired'] ?? false,
      isPassportRequired: json['IsPassportRequired'] ?? false,
      isDateOfBirthRequired: json['IsDateOfBirthRequired'] ?? false,
      isGenderRequired: json['IsGenderRequired'] ?? false,
      isMealRequired: json['IsMealRequired'] ?? false,
      isSeatRequired: json['IsSeatRequired'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'IsPanRequired': isPanRequired,
        'IsPassportRequired': isPassportRequired,
        'IsDateOfBirthRequired': isDateOfBirthRequired,
        'IsGenderRequired': isGenderRequired,
        'IsMealRequired': isMealRequired,
        'IsSeatRequired': isSeatRequired,
      };
}

// Fare Class
class Fare {
  final String currency;
  final int baseFare;
  final int tax;
  final double offeredFare;
  final double publishedFare;
  final double YQTax;

  Fare({
    required this.currency,
    required this.baseFare,
    required this.tax,
    required this.offeredFare,
    required this.publishedFare,
    required this.YQTax,
  });

  factory Fare.fromJson(Map<String, dynamic> json) {
    return Fare(
      currency: json['Currency']?.toString() ?? '',
      baseFare: _asInt(json['BaseFare']),
      tax: _asInt(json['Tax']),
      offeredFare: _asDouble(json['OfferedFare']),
      publishedFare: _asDouble(json['PublishedFare']),
      YQTax: _asDouble(json['YQTax']),
    );
  }

  Map<String, dynamic> toJson() => {
        'Currency': currency,
        'BaseFare': baseFare,
        'Tax': tax,
        'OfferedFare': offeredFare,
        'PublishedFare': publishedFare,
        'YQTax': YQTax,
      };
}

class FareBreakdown {
  final String currency;
  final int passengerType; // 1=ADT, 2=CHD, 3=INF
  final int passengerCount;
  final double baseFare;
  final double tax;
  final List<TaxBreakUp> taxBreakUp;
  final double yqTax;
  final double additionalTxnFeeOfrd;
  final double additionalTxnFeePub;
  final double pgCharge;
  final double supplierReissueCharges;

  FareBreakdown({
    required this.currency,
    required this.passengerType,
    required this.passengerCount,
    required this.baseFare,
    required this.tax,
    required this.taxBreakUp,
    required this.yqTax,
    required this.additionalTxnFeeOfrd,
    required this.additionalTxnFeePub,
    required this.pgCharge,
    required this.supplierReissueCharges,
  });

  factory FareBreakdown.fromJson(Map<String, dynamic> json) {
    return FareBreakdown(
      currency: json['Currency'] ?? '',
      passengerType: _asInt(json['PassengerType']),
      passengerCount: _asInt(json['PassengerCount']),
      baseFare: _asDouble(json['BaseFare']),
      tax: _asDouble(json['Tax']),
      taxBreakUp: (json['TaxBreakUp'] as List<dynamic>?)
          ?.map((e) => TaxBreakUp.fromJson(e))
          .toList() ??
          [],
      yqTax: _asDouble(json['YQTax']),
      additionalTxnFeeOfrd: _asDouble(json['AdditionalTxnFeeOfrd']),
      additionalTxnFeePub: _asDouble(json['AdditionalTxnFeePub']),
      pgCharge: _asDouble(json['PGCharge']),
      supplierReissueCharges: _asDouble(json['SupplierReissueCharges']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Currency': currency,
      'PassengerType': passengerType,
      'PassengerCount': passengerCount,
      'BaseFare': baseFare,
      'Tax': tax,
      'TaxBreakUp': taxBreakUp.map((e) => e.toJson()).toList(),
      'YQTax': yqTax,
      'AdditionalTxnFeeOfrd': additionalTxnFeeOfrd,
      'AdditionalTxnFeePub': additionalTxnFeePub,
      'PGCharge': pgCharge,
      'SupplierReissueCharges': supplierReissueCharges,
    };
  }
}

class TaxBreakUp {
  final String key;
  final double value;

  TaxBreakUp({
    required this.key,
    required this.value,
  });

  factory TaxBreakUp.fromJson(Map<String, dynamic> json) {
    return TaxBreakUp(
      key: json['key'] ?? '',
      value: (json['value'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'value': value,
    };
  }
}


// Segment
class Segment {
  final String airlineCode;
  final String airlineName;
  final String flightNumber;
  final String departureAirportCode;
  final String departureAirportName;
  final String departureCity;
  final String arrivalAirportCode;
  final String arrivalAirportName;
  final String arrivalCity;
  final String departureTime;
  final String arrivalTime;
  final String duration;
  final String aircraftType;
  final String cabinClass;
  final String mealType;
  final String baggage;
  final String checkInBaggage;
  final String cabinBaggage;

  Segment({
    required this.airlineCode,
    required this.airlineName,
    required this.flightNumber,
    required this.departureAirportCode,
    required this.departureAirportName,
    required this.departureCity,
    required this.arrivalAirportCode,
    required this.arrivalAirportName,
    required this.arrivalCity,
    required this.departureTime,
    required this.arrivalTime,
    required this.duration,
    required this.aircraftType,
    required this.cabinClass,
    required this.mealType,
    required this.baggage,
    required this.checkInBaggage,
    required this.cabinBaggage,
  });

  factory Segment.fromJson(Map<String, dynamic> json) {
    return Segment(
      airlineCode: json['AirlineCode']?.toString() ?? '',
      airlineName: json['AirlineName']?.toString() ?? '',
      flightNumber: json['FlightNumber']?.toString() ?? '',
      departureAirportCode: json['DepartureAirportCode']?.toString() ?? '',
      departureAirportName: json['DepartureAirportName']?.toString() ?? '',
      departureCity: json['DepartureCity']?.toString() ?? '',
      arrivalAirportCode: json['ArrivalAirportCode']?.toString() ?? '',
      arrivalAirportName: json['ArrivalAirportName']?.toString() ?? '',
      arrivalCity: json['ArrivalCity']?.toString() ?? '',
      departureTime: json['DepartureTime']?.toString() ?? '',
      arrivalTime: json['ArrivalTime']?.toString() ?? '',
      duration: json['Duration']?.toString() ?? '',
      aircraftType: json['AircraftType']?.toString() ?? '',
      cabinClass: json['CabinClass']?.toString() ?? '',
      mealType: json['MealType']?.toString() ?? '',
      baggage: json['Baggage']?.toString() ?? '',
      checkInBaggage: json['CheckInBaggage']?.toString() ?? '',
      cabinBaggage: json['CabinBaggage']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'AirlineCode': airlineCode,
        'AirlineName': airlineName,
        'FlightNumber': flightNumber,
        'DepartureAirportCode': departureAirportCode,
        'DepartureAirportName': departureAirportName,
        'DepartureCity': departureCity,
        'ArrivalAirportCode': arrivalAirportCode,
        'ArrivalAirportName': arrivalAirportName,
        'ArrivalCity': arrivalCity,
        'DepartureTime': departureTime,
        'ArrivalTime': arrivalTime,
        'Duration': duration,
        'AircraftType': aircraftType,
        'CabinClass': cabinClass,
        'MealType': mealType,
        'Baggage': baggage,
        'CheckInBaggage': checkInBaggage,
        'CabinBaggage': cabinBaggage,
      };
}

// Fare Rule
class FareRule {
  final String origin;
  final String destination;
  final String airlineCode;
  final String fareBasis;
  final String fareRuleText;
  final String fareRuleType;

  FareRule({
    required this.origin,
    required this.destination,
    required this.airlineCode,
    required this.fareBasis,
    required this.fareRuleText,
    required this.fareRuleType,
  });

  factory FareRule.fromJson(Map<String, dynamic> json) {
    return FareRule(
      origin: json['Origin']?.toString() ?? '',
      destination: json['Destination']?.toString() ?? '',
      airlineCode: json['AirlineCode']?.toString() ?? '',
      fareBasis: json['FareBasis']?.toString() ?? '',
      fareRuleText: json['FareRuleText']?.toString() ?? '',
      fareRuleType: json['FareRuleType']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'Origin': origin,
        'Destination': destination,
        'AirlineCode': airlineCode,
        'FareBasis': fareBasis,
        'FareRuleText': fareRuleText,
        'FareRuleType': fareRuleType,
      };
}

// Mini Fare Rule
class MiniFareRule {
  final String origin;
  final String destination;
  final String airlineCode;
  final String fareBasis;
  final String fareRuleText;
  final String fareRuleType;

  MiniFareRule({
    required this.origin,
    required this.destination,
    required this.airlineCode,
    required this.fareBasis,
    required this.fareRuleText,
    required this.fareRuleType,
  });

  factory MiniFareRule.fromJson(Map<String, dynamic> json) {
    return MiniFareRule(
      origin: json['Origin']?.toString() ?? '',
      destination: json['Destination']?.toString() ?? '',
      airlineCode: json['AirlineCode']?.toString() ?? '',
      fareBasis: json['FareBasis']?.toString() ?? '',
      fareRuleText: json['FareRuleText']?.toString() ?? '',
      fareRuleType: json['FareRuleType']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'Origin': origin,
        'Destination': destination,
        'AirlineCode': airlineCode,
        'FareBasis': fareBasis,
        'FareRuleText': fareRuleText,
        'FareRuleType': fareRuleType,
      };
}

// Fare Classification
class FareClassification {
  final String fareType;
  final String fareCategory;
  final String fareSubCategory;
  final String fareBasis;
  final String fareRule;

  FareClassification({
    required this.fareType,
    required this.fareCategory,
    required this.fareSubCategory,
    required this.fareBasis,
    required this.fareRule,
  });

  factory FareClassification.fromJson(Map<String, dynamic> json) {
    return FareClassification(
      fareType: json['FareType']?.toString() ?? '',
      fareCategory: json['FareCategory']?.toString() ?? '',
      fareSubCategory: json['FareSubCategory']?.toString() ?? '',
      fareBasis: json['FareBasis']?.toString() ?? '',
      fareRule: json['FareRule']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'FareType': fareType,
        'FareCategory': fareCategory,
        'FareSubCategory': fareSubCategory,
        'FareBasis': fareBasis,
        'FareRule': fareRule,
      };
}
