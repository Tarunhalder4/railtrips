class FlightSearchRequest {
  final String agentId;
  final int adultCount;
  final int childCount;
  final int infantCount;
  final int journeyType;
  final bool domestic;
  final bool directFlight;
  final bool oneStopFlight;
  final List<String>? preferredAirlines;
  final List<String>? sources;
  final List<FlightSegment> segments;
  final int resultFareType;

  FlightSearchRequest({
    required this.agentId,
    required this.adultCount,
    required this.childCount,
    required this.infantCount,
    required this.journeyType,
    required this.domestic,
    required this.directFlight,
    required this.oneStopFlight,
    required this.preferredAirlines,
    required this.sources,
    required this.segments,
    required this.resultFareType,
  });

  factory FlightSearchRequest.fromJson(Map<String, dynamic> json) {
    return FlightSearchRequest(
      agentId: json['agentId'],
      adultCount: json['adultCount'],
      childCount: json['childCount'],
      infantCount: json['infantCount'],
      journeyType: json['journeyType'],
      domestic: json['domestic'],
      directFlight: json['directFlight'],
      oneStopFlight: json['oneStopFlight'],
      preferredAirlines: json['preferredAirlines'] != null
          ? List<String>.from(json['preferredAirlines'])
          : null,
      sources: json['sources'] != null
          ? List<String>.from(json['sources'])
          : null,
      segments: (json['segments'] as List)
          .map((e) => FlightSegment.fromJson(e))
          .toList(),
      resultFareType: json['resultFareType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'agentId': agentId,
      'adultCount': adultCount,
      'childCount': childCount,
      'infantCount': infantCount,
      'journeyType': journeyType,
      'domestic': domestic,
      'directFlight': directFlight,
      'oneStopFlight': oneStopFlight,
      'preferredAirlines': preferredAirlines,
      'sources': sources,
      'segments': segments.map((e) => e.toJson()).toList(),
      'resultFareType': resultFareType,
    };
  }
}

class FlightSegment {
  final String origin;
  final String destination;
  final int flightCabinClass;
  // final DateTime preferredDepartureTime;
  // final DateTime preferredArrivalTime;
  final String preferredDepartureTime;
  final String preferredArrivalTime;

  FlightSegment({
    required this.origin,
    required this.destination,
    required this.flightCabinClass,
    required this.preferredDepartureTime,
    required this.preferredArrivalTime,
  });

  factory FlightSegment.fromJson(Map<String, dynamic> json) {
    return FlightSegment(
      origin: json['origin'],
      destination: json['destination'],
      flightCabinClass: json['flightCabinClass'],
      // preferredDepartureTime: DateTime.parse(json['preferredDepartureTime']),
      // preferredArrivalTime: DateTime.parse(json['preferredArrivalTime']),
      preferredDepartureTime: json['preferredDepartureTime'],
      preferredArrivalTime: json['preferredArrivalTime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'origin': origin,
      'destination': destination,
      'flightCabinClass': flightCabinClass,
      // 'preferredDepartureTime': preferredDepartureTime.toIso8601String(),
      // 'preferredArrivalTime': preferredArrivalTime.toIso8601String(),
      'preferredDepartureTime': preferredDepartureTime,
      'preferredArrivalTime': preferredArrivalTime,
    };
  }
}
