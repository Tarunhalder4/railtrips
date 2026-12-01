class ResponseModel {
  final int responseStatus;
  ErrorModel? error;
  final String? traceId;
  final String? origin;
  final String? destination;
  final List<List<ResultModel>>? results;

  ResponseModel({
    required this.responseStatus,
    this.error,
    required this.traceId,
    required this.origin,
    required this.destination,
    this.results,
  });

  factory ResponseModel.fromJson(Map<String, dynamic>? json) {
    return ResponseModel(
      responseStatus: json?['ResponseStatus'] ?? 0,
      error:
          json?['Error'] != null ? ErrorModel.fromJson(json?['Error']) : null,
      traceId: json?['TraceId'] ?? "",
      origin: json?['Origin'] ?? "",
      destination: json?['Destination'] ?? "",
      results: json?['Results'] != null
          ? (json!['Results'] as List)
              .map((resultList) => (resultList as List)
                  .where((result) => result != null)
                  .map((result) =>
                      ResultModel.fromJson(result as Map<String, dynamic>))
                  .toList())
              .toList()
          : null,
    );
  }
}

class ErrorModel {
  final int errorCode;
  final String? errorMessage;

  ErrorModel({
    required this.errorCode,
    required this.errorMessage,
  });

  factory ErrorModel.fromJson(Map<String, dynamic> json) {
    return ErrorModel(
      errorCode: json['ErrorCode'],
      errorMessage: json['ErrorMessage'],
    );
  }
}

class ResultModel {
  final String? resultIndex;
  final bool isRefundable;
  final bool isLCC;
  final FareModel fare;
  final List<SegmentModel> segments;
  final FareClassification fareClassification;

  ResultModel(
      {required this.resultIndex,
      required this.isRefundable,
      required this.isLCC,
      required this.fare,
      required this.segments,
      required this.fareClassification});

  factory ResultModel.fromJson(Map<String, dynamic> json) {
    final segmentsJson = json['Segments'];
    final firstSegmentList = segmentsJson is List && segmentsJson.isNotEmpty
        ? segmentsJson[0] as List?
        : null;

    return ResultModel(
        resultIndex: json['ResultIndex'],
        isRefundable: json['IsRefundable'] ?? false,
        isLCC: json['IsLCC'] ?? false,
        fare: FareModel.fromJson(
            (json['Fare'] as Map<String, dynamic>?) ?? {}),
        segments: (firstSegmentList ?? [])
            .map((segment) =>
                SegmentModel.fromJson(segment as Map<String, dynamic>))
            .toList(),
        fareClassification: FareClassification.fromJson(
            (json['FareClassification'] as Map<String, dynamic>?) ?? {}));
  }
}

class FareModel {
  final String? currency;
  final double baseFare;
  final double tax;
  final double publishedFare;

  FareModel({
    required this.currency,
    required this.baseFare,
    required this.tax,
    required this.publishedFare,
  });

  factory FareModel.fromJson(Map<String, dynamic> json) {
    return FareModel(
      currency: json['Currency'],
      baseFare: (json['BaseFare'] as num?)?.toDouble() ?? 0.0,
      tax: (json['Tax'] as num?)?.toDouble() ?? 0.0,
      publishedFare: (json['PublishedFare'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class SegmentModel {
  final String? baggage;
  final String? cabinBaggage;
  final dynamic cabinClass;
  final dynamic tripIndicator;
  final dynamic noOfSeatAvailable;
  final dynamic segmentIndicator;
  final int groundTime;
  final dynamic craft;
  final String? flightStatus;
  final Airline airline;
  final Origin origin;
  final Destination destination;
  final int duration;
  FareClassification? fareClassification;
  String? supplierFareClass;

  SegmentModel({
    required this.baggage,
    required this.cabinBaggage,
    required this.cabinClass,
    required this.tripIndicator,
    required this.noOfSeatAvailable,
    required this.segmentIndicator,
    required this.groundTime,
    required this.craft,
    required this.flightStatus,
    required this.airline,
    required this.origin,
    required this.destination,
    required this.duration,
    required this.supplierFareClass,
  });

  factory SegmentModel.fromJson(Map<String, dynamic> json) {
    return SegmentModel(
      baggage: json['Baggage'],
      cabinBaggage: json['CabinBaggage'],
      cabinClass: json['CabinClass'],
      tripIndicator: json['TripIndicator'],
      noOfSeatAvailable: json['NoOfSeatAvailable'],
      segmentIndicator: json['SegmentIndicator'],
      groundTime: json['GroundTime'] ?? 0,
      craft: json['Craft'],
      flightStatus: json['FlightStatus'],
      airline: Airline.fromJson(
          (json['Airline'] as Map<String, dynamic>?) ?? {}),
      origin: Origin.fromJson(
          (json['Origin'] as Map<String, dynamic>?) ?? {}),
      destination: Destination.fromJson(
          (json['Destination'] as Map<String, dynamic>?) ?? {}),
      duration: json['Duration'] ?? 0,
      supplierFareClass: json['SupplierFareClass'] ?? "",
    );
  }
}

class Airline {
  final String? airlineCode;
  final String? airlineName;
  final String? flightNumber;
  final String? fareClass;
  final String? operatingCarrier;

  Airline({
    required this.airlineCode,
    required this.airlineName,
    required this.flightNumber,
    required this.fareClass,
    required this.operatingCarrier,
  });

  // Factory method to create an instance from JSON
  factory Airline.fromJson(Map<String, dynamic> json) {
    return Airline(
      airlineCode: json['AirlineCode'] ?? '',
      airlineName: json['AirlineName'] ?? '',
      flightNumber: json['FlightNumber'] ?? '',
      fareClass: json['FareClass'] ?? '',
      operatingCarrier: json['OperatingCarrier'] ?? '',
    );
  }

  // Method to convert an instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'AirlineCode': airlineCode,
      'AirlineName': airlineName,
      'FlightNumber': flightNumber,
      'FareClass': fareClass,
      'OperatingCarrier': operatingCarrier,
    };
  }
}

class Origin {
  final Airport airport;
  final String? depTime;

  Origin({
    required this.airport,
    required this.depTime,
  });

  // Factory constructor for parsing JSON
  factory Origin.fromJson(Map<String, dynamic> json) {
    return Origin(
      airport: Airport.fromJson(
          (json['Airport'] as Map<String, dynamic>?) ?? {}),
      depTime: json['DepTime'] ?? '',
    );
  }

  // Method to convert the object back to JSON
  Map<String, dynamic> toJson() {
    return {
      'Airport': airport.toJson(),
      'DepTime': depTime,
    };
  }
}

class Destination {
  final Airport airport;
  final String arrTime;

  Destination({
    required this.airport,
    required this.arrTime,
  });

  // Factory constructor for parsing JSON
  factory Destination.fromJson(Map<String, dynamic> json) {
    return Destination(
      airport: Airport.fromJson(
          (json['Airport'] as Map<String, dynamic>?) ?? {}),
      arrTime: json['ArrTime'] ?? '',
    );
  }

  // Method to convert the object back to JSON
  Map<String, dynamic> toJson() {
    return {
      'Airport': airport.toJson(),
      'ArrTime': arrTime,
    };
  }
}

class Airport {
  String? airportCode;
  String? airportName;
  String? terminal;
  String? cityCode;
  String? cityName;
  String? countryCode;
  String? countryName;

  Airport({
    required this.airportCode,
    required this.airportName,
    this.terminal = "",
    this.cityCode = "",
    required this.cityName,
    this.countryCode = "",
    required this.countryName,
  });

  // Factory constructor for parsing JSON
  factory Airport.fromJson(Map<String, dynamic> json) {
    return Airport(
      airportCode: json['AirportCode'] ?? '',
      airportName: json['AirportName'] ?? '',
      terminal: json['Terminal'] ?? '',
      cityCode: json['CityCode'] ?? '',
      cityName: json['CityName'] ?? '',
      countryCode: json['CountryCode'] ?? '',
      countryName: json['CountryName'] ?? '',
    );
  }

  factory Airport.fromJson1(Map<String, dynamic> json) {
    return Airport(
      airportCode: json['airportCode'] ?? '',
      airportName: json['airportName'] ?? '',
      cityName: json['cityName'] ?? '',
      countryName: json['countryName'] ?? '',
    );
  }

  // Method to convert the object back to JSON
  Map<String, dynamic> toJson() {
    return {
      'AirportCode': airportCode,
      'AirportName': airportName,
      'Terminal': terminal,
      'CityCode': cityCode,
      'CityName': cityName,
      'CountryCode': countryCode,
      'CountryName': countryName,
    };
  }
}

class FareClassification {
  final String color;
  final String type;

  FareClassification({
    required this.color,
    required this.type,
  });

  // Factory constructor to create an instance from JSON
  factory FareClassification.fromJson(Map<String, dynamic> json) {
    return FareClassification(
        color: json['Color'] ?? '', type: json['Type'] ?? '');
  }

  // Method to convert an instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'Color': color,
      'Type': type,
    };
  }
}
