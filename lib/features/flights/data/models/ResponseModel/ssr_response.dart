class SsrResponse {
  final int? ResponseStatus;
  final Error1? Error;
  final String? TraceId;
  final List<List<BaggageModel>>? Baggage;
  final List<List<MealDynamicModel>>? MealDynamic;
  final SeatDynamic? seatDynamic;
  final List<dynamic>? SpecialServices;

  SsrResponse({
    this.ResponseStatus,
    this.Error,
    this.TraceId,
    this.Baggage,
    this.MealDynamic,
    this.seatDynamic,
    this.SpecialServices,
  });

  factory SsrResponse.fromJson(Map<String, dynamic> json) => SsrResponse(
        ResponseStatus: json['ResponseStatus'],
        Error: json['Error'] != null ? Error1.fromJson(json['Error']) : null,
        TraceId: json['TraceId'],
        Baggage: json['Baggage'] != null
            ? (json['Baggage'] as List)
                .map((innerList) => (innerList as List)
                    .map((item) => BaggageModel.fromJson(item))
                    .toList())
                .toList()
            : [],
        MealDynamic: json['MealDynamic'] != null
            ? (json['MealDynamic'] as List)
                .map((outerList) => (outerList as List)
                    .map((item) => MealDynamicModel.fromJson(item))
                    .toList())
                .toList()
            : null,
        seatDynamic:
            (json['SeatDynamic'] != null && json['SeatDynamic'].isNotEmpty)
                ? SeatDynamic.fromJson(json['SeatDynamic'][0])
                : null,
        SpecialServices: json['SpecialServices'],
      );

  Map<String, dynamic> toJson() => {
        'ResponseStatus': ResponseStatus,
        'Error': Error?.toJson(),
        'TraceId': TraceId,
        'Baggage': Baggage,
        'MealDynamic': MealDynamic,
        'SeatDynamic': SeatDynamic,
        'SpecialServices': SpecialServices,
      };
}

class Error1 {
  final int? ErrorCode;
  final String? ErrorMessage;

  Error1({this.ErrorCode, this.ErrorMessage});

  factory Error1.fromJson(Map<String, dynamic> json) => Error1(
        ErrorCode: json['ErrorCode'],
        ErrorMessage: json['ErrorMessage'],
      );

  Map<String, dynamic> toJson() => {
        'ErrorCode': ErrorCode,
        'ErrorMessage': ErrorMessage,
      };
}

class MealDynamicModel {
  final String airlineCode;
  final String flightNumber;
  final int wayType;
  final String code;
  final int description;
  final String airlineDescription;
  final int quantity;
  final String currency;
  final double price;
  final String origin;
  final String destination;

  MealDynamicModel({
    required this.airlineCode,
    required this.flightNumber,
    required this.wayType,
    required this.code,
    required this.description,
    required this.airlineDescription,
    required this.quantity,
    required this.currency,
    required this.price,
    required this.origin,
    required this.destination,
  });

  factory MealDynamicModel.fromJson(Map<String, dynamic> json) {
    print("new data get ${json.toString()}");
    return MealDynamicModel(
      airlineCode: json['AirlineCode'] ?? '',
      flightNumber: json['FlightNumber'] ?? '',
      wayType: json['WayType'] ?? 0,
      code: json['Code'] ?? '',
      description: json['Description'] ?? 0,
      airlineDescription: json['AirlineDescription'] ?? '',
      quantity: json['Quantity'] ?? 0,
      currency: json['Currency'] ?? '',
      price: (json['Price'] ?? 0).toDouble(),
      origin: json['Origin'] ?? '',
      destination: json['Destination'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'AirlineCode': airlineCode,
      'FlightNumber': flightNumber,
      'WayType': wayType,
      'Code': code,
      'Description': description,
      'AirlineDescription': airlineDescription,
      'Quantity': quantity,
      'Currency': currency,
      'Price': price,
      'Origin': origin,
      'Destination': destination,
    };
  }
}

class BaggageModel {
  final String airlineCode;
  final String flightNumber;
  final int wayType;
  final String code;
  final dynamic description;
  final dynamic weight;
  final String currency;
  final num price;
  final String origin;
  final String destination;
  final String text;

  BaggageModel({
    required this.airlineCode,
    required this.flightNumber,
    required this.wayType,
    required this.code,
    required this.description,
    required this.weight,
    required this.currency,
    required this.price,
    required this.origin,
    required this.destination,
    required this.text,
  });

  factory BaggageModel.fromJson(Map<String, dynamic> json) {
    return BaggageModel(
      airlineCode: json['AirlineCode'] ?? '',
      flightNumber: json['FlightNumber'] ?? '',
      wayType: json['WayType'] ?? 0,
      code: json['Code'] ?? '',
      description: json['Description'] ?? 0,
      weight: json['Weight'] ?? "",
      currency: json['Currency'] ?? '',
      price: json['Price'] ?? 0,
      origin: json['Origin'] ?? '',
      destination: json['Destination'] ?? '',
      text: json['Text'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'AirlineCode': airlineCode,
      'FlightNumber': flightNumber,
      'WayType': wayType,
      'Code': code,
      'Description': description,
      'Weight': weight,
      'Currency': currency,
      'Price': price,
      'Origin': origin,
      'Destination': destination,
      'Text': text,
    };
  }
}

class SeatDynamic {
  List<SegmentSeat>? segmentSeat;

  SeatDynamic({this.segmentSeat});

  SeatDynamic.fromJson(Map<String, dynamic> json) {
    if (json['SegmentSeat'] != null) {
      segmentSeat = <SegmentSeat>[];
      json['SegmentSeat'].forEach((v) {
        segmentSeat!.add(SegmentSeat.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'SegmentSeat': segmentSeat?.map((e) => e.toJson()).toList(),
    };
  }
}

class SegmentSeat {
  List<RowSeats>? rowSeats;

  SegmentSeat({this.rowSeats});

  factory SegmentSeat.fromJson(Map<String, dynamic> json) {
    return SegmentSeat(
      rowSeats: (json['RowSeats'] as List<dynamic>?)
          ?.map((e) => RowSeats.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'RowSeats': rowSeats?.map((e) => e.toJson()).toList(),
    };
  }
}

class RowSeats {
  List<Seat>? seats;

  RowSeats({this.seats});

  factory RowSeats.fromJson(Map<String, dynamic> json) {
    return RowSeats(
      seats: (json['Seats'] as List<dynamic>?)
          ?.map((e) => Seat.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Seats': seats?.map((e) => e.toJson()).toList(),
    };
  }
}

class SeatDynamicModel {
  List<SegmentSeat>? segmentSeat;

  SeatDynamicModel({this.segmentSeat});

  factory SeatDynamicModel.fromJson(Map<String, dynamic> json) {
    return SeatDynamicModel(
      segmentSeat: (json['SegmentSeat'] as List<dynamic>?)
          ?.map((e) => SegmentSeat.fromJson(e))
          .toList(),
    );
  }
}

class Seat {
  String? airlineCode;
  String? flightNumber;
  String? craftType;
  String? origin;
  String? destination;
  int? availablityType;
  int? description;
  String? code;
  String? rowNo;
  String? seatNo;
  int? seatType;
  int? seatWayType;
  int? compartment;
  int? deck;
  String? currency;
  int? price;

  Seat({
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

  factory Seat.fromJson(Map<String, dynamic> json) {
    return Seat(
      airlineCode: json['AirlineCode'],
      flightNumber: json['FlightNumber'],
      craftType: json['CraftType'],
      origin: json['Origin'],
      destination: json['Destination'],
      availablityType: json['AvailablityType'],
      description: json['Description'],
      code: json['Code'],
      rowNo: json['RowNo'],
      seatNo: json['SeatNo'],
      seatType: json['SeatType'],
      seatWayType: json['SeatWayType'],
      compartment: json['Compartment'],
      deck: json['Deck'],
      currency: json['Currency'],
      price: (json['Price']),
    );
  }

  Map<String, dynamic> toJson() => {
        "AirlineCode": airlineCode,
        "FlightNumber": flightNumber,
        "CraftType": craftType,
        "Origin": origin,
        "Destination": destination,
        "AvailablityType": availablityType,
        "Description": description,
        "Code": code,
        "RowNo": rowNo,
        "SeatNo": seatNo,
        "SeatType": seatType,
        "SeatWayType": seatWayType,
        "Compartment": compartment,
        "Deck": deck,
        "Currency": currency,
        "Price": price,
      };
}
