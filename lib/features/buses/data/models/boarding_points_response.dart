class GetBusRouteDetailResponse {
  final GetBusRouteDetailResult getBusRouteDetailResult;

  GetBusRouteDetailResponse({
    required this.getBusRouteDetailResult,
  });

  factory GetBusRouteDetailResponse.fromJson(Map<String, dynamic> json) {
    return GetBusRouteDetailResponse(
      getBusRouteDetailResult:
          GetBusRouteDetailResult.fromJson(json['GetBusRouteDetailResult']),
    );
  }
}

class GetBusRouteDetailResult {
  final int responseStatus;
  final Error error;
  final String traceId;
  final List<BoardingPointDetail> boardingPointsDetails;
  final List<DroppingPointDetail> droppingPointsDetails;

  GetBusRouteDetailResult({
    required this.responseStatus,
    required this.error,
    required this.traceId,
    required this.boardingPointsDetails,
    required this.droppingPointsDetails,
  });

  factory GetBusRouteDetailResult.fromJson(Map<String, dynamic> json) {
    return GetBusRouteDetailResult(
      responseStatus: json['ResponseStatus'],
      error: Error.fromJson(json['Error']),
      traceId: json['TraceId'],
      boardingPointsDetails: (json['BoardingPointsDetails'] as List<dynamic>?)
              ?.map((e) => BoardingPointDetail.fromJson(e))
              .toList() ??
          [],
      droppingPointsDetails: (json['DroppingPointsDetails'] as List<dynamic>?)
              ?.map((e) => DroppingPointDetail.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class Error {
  final int errorCode;
  final String errorMessage;

  Error({
    required this.errorCode,
    required this.errorMessage,
  });

  factory Error.fromJson(Map<String, dynamic> json) {
    return Error(
      errorCode: json['ErrorCode'],
      errorMessage: json['ErrorMessage'],
    );
  }
}

class BoardingPointDetail {
  final String cityPointAddress;
  final String cityPointContactNumber;
  final int cityPointIndex;
  final String cityPointLandmark;
  final String cityPointLocation;
  final String cityPointName;
  final String cityPointTime;

  BoardingPointDetail({
    required this.cityPointAddress,
    required this.cityPointContactNumber,
    required this.cityPointIndex,
    required this.cityPointLandmark,
    required this.cityPointLocation,
    required this.cityPointName,
    required this.cityPointTime,
  });

  factory BoardingPointDetail.fromJson(Map<String, dynamic> json) {
    return BoardingPointDetail(
      cityPointAddress: json['CityPointAddress'] ?? '',
      cityPointContactNumber: json['CityPointContactNumber'] ?? '',
      cityPointIndex: json['CityPointIndex'] ?? 0,
      cityPointLandmark: json['CityPointLandmark'] ?? '',
      cityPointLocation: json['CityPointLocation'] ?? '',
      cityPointName: json['CityPointName'] ?? '',
      cityPointTime: json['CityPointTime'] ?? '',
    );
  }
}

class DroppingPointDetail {
  final int cityPointIndex;
  final String cityPointLocation;
  final String cityPointName;
  final String cityPointTime;

  DroppingPointDetail({
    required this.cityPointIndex,
    required this.cityPointLocation,
    required this.cityPointName,
    required this.cityPointTime,
  });

  factory DroppingPointDetail.fromJson(Map<String, dynamic> json) {
    return DroppingPointDetail(
      cityPointIndex: json['CityPointIndex'] ?? 0,
      cityPointLocation: json['CityPointLocation'] ?? '',
      cityPointName: json['CityPointName'] ?? '',
      cityPointTime: json['CityPointTime'] ?? '',
    );
  }
}
