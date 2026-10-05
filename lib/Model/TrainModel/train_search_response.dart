class TrainSearchResponse {
  final Station from;
  final Station to;
  final int count;
  final String source;
  final List<Train> trains;

  TrainSearchResponse({
    required this.from,
    required this.to,
    required this.count,
    required this.source,
    required this.trains,
  });

  factory TrainSearchResponse.fromJson(Map<String, dynamic> json) {
    return TrainSearchResponse(
      from: Station.fromJson(json['from']),
      to: Station.fromJson(json['to']),
      count: json['count'],
      source: json['source'],
      trains: (json['trains'] as List)
          .map((e) => Train.fromJson(e))
          .toList(),
    );
  }
}

class Station {
  final String code;
  final String name;
  final String requestedCode;

  Station({
    required this.code,
    required this.name,
    required this.requestedCode,
  });

  factory Station.fromJson(Map<String, dynamic> json) {
    return Station(
      code: json['code'],
      name: json['name'],
      requestedCode: json['requestedCode'],
    );
  }
}

class Train {
  final String number;
  final String name;
  final String fullName;
  final String type;
  final String fromCode;
  final String fromName;
  final String departure;
  final String toCode;
  final String toName;
  final String arrival;
  final String travelTime;
  final int travelMinutes;
  final String runningDays;
  final List<String> runsOn;
  final int distanceKm;
  final List<String> classes;
  final String originCode;
  final String originName;
  final String destinationCode;
  final String destinationName;
  final String runsFrom;
  final String runsUntil;
  final List<Fare> fares;

  Train({
    required this.number,
    required this.name,
    required this.fullName,
    required this.type,
    required this.fromCode,
    required this.fromName,
    required this.departure,
    required this.toCode,
    required this.toName,
    required this.arrival,
    required this.travelTime,
    required this.travelMinutes,
    required this.runningDays,
    required this.runsOn,
    required this.distanceKm,
    required this.classes,
    required this.originCode,
    required this.originName,
    required this.destinationCode,
    required this.destinationName,
    required this.runsFrom,
    required this.runsUntil,
    required this.fares,
  });

  factory Train.fromJson(Map<String, dynamic> json) {
    return Train(
      number: json['number'],
      name: json['name'],
      fullName: json['fullName'],
      type: json['type'],
      fromCode: json['fromCode'],
      fromName: json['fromName'],
      departure: json['departure'],
      toCode: json['toCode'],
      toName: json['toName'],
      arrival: json['arrival'],
      travelTime: json['travelTime'],
      travelMinutes: json['travelMinutes'],
      runningDays: json['runningDays'],
      runsOn: List<String>.from(json['runsOn']),
      distanceKm: json['distanceKm'],
      classes: List<String>.from(json['classes']),
      originCode: json['originCode'],
      originName: json['originName'],
      destinationCode: json['destinationCode'],
      destinationName: json['destinationName'],
      runsFrom: json['runsFrom'],
      runsUntil: json['runsUntil'],
      fares: (json['fares'] as List)
          .map((e) => Fare.fromJson(e))
          .toList(),
    );
  }
}

class Fare {
  final String code;
  final int adult;
  final int child;

  Fare({
    required this.code,
    required this.adult,
    required this.child,
  });

  factory Fare.fromJson(Map<String, dynamic> json) {
    return Fare(
      code: json['code'],
      adult: json['adult'],
      child: json['child'],
    );
  }
}