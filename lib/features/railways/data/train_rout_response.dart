class TrainRouteResponse{
  final String? number;
  final String? name;
  final String? boardCode;
  final String? leaveCode;
  final List<TrainStop> stops;

  TrainRouteResponse({
    required this.number,
    required this.name,
    required this.boardCode,
    required this.leaveCode,
    required this.stops,
  });

  factory TrainRouteResponse.fromJson(Map<String, dynamic> json) {
    return TrainRouteResponse(
      number: json['number'],
      name: json['name'],
      boardCode: json['boardCode'],
      leaveCode: json['leaveCode'],
      stops: (json['stops'] as List)
          .map((e) => TrainStop.fromJson(e))
          .toList(),
    );
  }
}

class TrainStop {
  final int sequence;
  final String? code;
  final String? name;
  final String? arrival;
  final String? departure;
  final int haltMinutes;
  final int day;
  final int distanceKm;
  final String? platform;
  final bool boarding;
  final bool alighting;

  TrainStop({
    required this.sequence,
    required this.code,
    required this.name,
    required this.arrival,
    required this.departure,
    required this.haltMinutes,
    required this.day,
    required this.distanceKm,
    required this.platform,
    required this.boarding,
    required this.alighting,
  });

  factory TrainStop.fromJson(Map<String, dynamic> json) {
    return TrainStop(
      sequence: json['sequence'],
      code: json['code'],
      name: json['name'],
      arrival: json['arrival'],
      departure: json['departure'],
      haltMinutes: json['haltMinutes'],
      day: json['day'],
      distanceKm: json['distanceKm'],
      platform: json['platform'],
      boarding: json['boarding'],
      alighting: json['alighting'],
    );
  }
}