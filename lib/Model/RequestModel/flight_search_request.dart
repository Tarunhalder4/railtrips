class FlightSearchRequest {
  final String originCity;
  final String destinationCity;
  final String journeyDate;
  final String returnDate;
  final String flightTime;
  final int journeyType;
  final bool directFlight;
  final bool oneStopFlight;
  final int cabinClass;
  final int adult;
  final int child;
  final int infant;
  final String? preferredAirline;
  final String? sourcesAirline;
  final int fareType;

  FlightSearchRequest({
    required this.originCity,
    required this.destinationCity,
    required this.journeyDate,
    required this.returnDate,
    required this.flightTime,
    required this.journeyType,
    required this.directFlight,
    required this.oneStopFlight,
    required this.cabinClass,
    required this.adult,
    required this.child,
    required this.infant,
    this.preferredAirline,
    this.sourcesAirline,
    required this.fareType,
  });

  // Factory constructor to create an instance from JSON
  factory FlightSearchRequest.fromJson(Map<String, dynamic> json) {
    return FlightSearchRequest(
      originCity: json['OriginCity'],
      destinationCity: json['DestinationCity'],
      journeyDate: json['JourneyDate'],
      returnDate: json['ReturnDate'],
      flightTime: json['FlightTime'],
      journeyType: json['JourneyType'],
      directFlight: json['DirectFlight'],
      oneStopFlight: json['OneStopFlight'],
      cabinClass: json['CabinClass'],
      adult: json['Adult'],
      child: json['Child'],
      infant: json['Infant'],
      preferredAirline: json['PreferreAirline'],
      sourcesAirline: json['SourcesAirLine'],
      fareType: json['FareType'],
    );
  }

  // Method to convert the instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'OriginCity': originCity,
      'DestinationCity': destinationCity,
      'JourneyDate': journeyDate,
      'ReturnDate': returnDate,
      'FlightTime': flightTime,
      'JourneyType': journeyType,
      'DirectFlight': directFlight,
      'OneStopFlight': oneStopFlight,
      'CabinClass': cabinClass,
      'Adult': adult,
      'Child': child,
      'Infant': infant,
      'PreferreAirline': preferredAirline,
      'SourcesAirLine': sourcesAirline,
      'FareType': fareType,
    };
  }
}
