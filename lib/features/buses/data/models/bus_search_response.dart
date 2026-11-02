class BusSearchResponse {
  final BusSearchResult busSearchResult;
  final double appCharge;

  BusSearchResponse({
    required this.busSearchResult,
    required this.appCharge,
  });

  factory BusSearchResponse.fromJson(Map<String, dynamic> json) {
    return BusSearchResponse(
      busSearchResult: BusSearchResult.fromJson(json['BusSearchResult']),
      appCharge: json['APPCharge']?.toDouble() ?? 0.0,
    );
  }
}

class BusSearchResult {
  final int responseStatus;
  final Error error;
  final String destination;
  final String origin;
  final String traceId;
  final List<BusResult> busResults;

  BusSearchResult({
    required this.responseStatus,
    required this.error,
    required this.destination,
    required this.origin,
    required this.traceId,
    required this.busResults,
  });

  factory BusSearchResult.fromJson(Map<String, dynamic> json) {
    return BusSearchResult(
      responseStatus: json['ResponseStatus'] ?? 0,
      error: Error.fromJson(json['Error'] ?? {}),
      destination: json['Destination'] ?? '',
      origin: json['Origin'] ?? '',
      traceId: json['TraceId'] ?? '',
      busResults: (json['BusResults'] as List<dynamic>?)
              ?.map((e) => BusResult.fromJson(e))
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
      errorCode: json['ErrorCode'] ?? 0,
      errorMessage: json['ErrorMessage'] ?? '',
    );
  }
}

class BusResult {
  final int resultIndex;
  final String arrivalTime;
  final int availableSeats;
  final String departureTime;
  final String routeId;
  final String busType;
  final String serviceName;
  final String travelName;
  final bool idProofRequired;
  final bool isDropPointMandatory;
  final bool liveTrackingAvailable;
  final bool mTicketEnabled;
  final int maxSeatsPerTicket;
  final int operatorId;
  final bool partialCancellationAllowed;
  final List<BoardingPoint> boardingPointsDetails;
  final List<DroppingPoint> droppingPointsDetails;
  final BusPrice busPrice;
  final List<CancellationPolicy> cancellationPolicies;

  BusResult({
    required this.resultIndex,
    required this.arrivalTime,
    required this.availableSeats,
    required this.departureTime,
    required this.routeId,
    required this.busType,
    required this.serviceName,
    required this.travelName,
    required this.idProofRequired,
    required this.isDropPointMandatory,
    required this.liveTrackingAvailable,
    required this.mTicketEnabled,
    required this.maxSeatsPerTicket,
    required this.operatorId,
    required this.partialCancellationAllowed,
    required this.boardingPointsDetails,
    required this.droppingPointsDetails,
    required this.busPrice,
    required this.cancellationPolicies,
  });

  factory BusResult.fromJson(Map<String, dynamic> json) {
    return BusResult(
      resultIndex: json['ResultIndex'] ?? 0,
      arrivalTime: json['ArrivalTime'] ?? '',
      availableSeats: json['AvailableSeats'] ?? 0,
      departureTime: json['DepartureTime'] ?? '',
      routeId: json['RouteId'] ?? '',
      busType: json['BusType'] ?? '',
      serviceName: json['ServiceName'] ?? '',
      travelName: json['TravelName'] ?? '',
      idProofRequired: json['IdProofRequired'] ?? false,
      isDropPointMandatory: json['IsDropPointMandatory'] ?? false,
      liveTrackingAvailable: json['LiveTrackingAvailable'] ?? false,
      mTicketEnabled: json['MTicketEnabled'] ?? false,
      maxSeatsPerTicket: json['MaxSeatsPerTicket'] ?? 0,
      operatorId: json['OperatorId'] ?? 0,
      partialCancellationAllowed: json['PartialCancellationAllowed'] ?? false,
      boardingPointsDetails: (json['BoardingPointsDetails'] as List<dynamic>?)
              ?.map((e) => BoardingPoint.fromJson(e))
              .toList() ??
          [],
      droppingPointsDetails: (json['DroppingPointsDetails'] as List<dynamic>?)
              ?.map((e) => DroppingPoint.fromJson(e))
              .toList() ??
          [],
      busPrice: BusPrice.fromJson(json['BusPrice'] ?? {}),
      cancellationPolicies: (json['CancellationPolicies'] as List<dynamic>?)
              ?.map((e) => CancellationPolicy.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class BoardingPoint {
  final int cityPointIndex;
  final String cityPointLocation;
  final String cityPointName;
  final String cityPointTime;

  BoardingPoint({
    required this.cityPointIndex,
    required this.cityPointLocation,
    required this.cityPointName,
    required this.cityPointTime,
  });

  factory BoardingPoint.fromJson(Map<String, dynamic> json) {
    return BoardingPoint(
      cityPointIndex: json['CityPointIndex'] ?? 0,
      cityPointLocation: json['CityPointLocation'] ?? '',
      cityPointName: json['CityPointName'] ?? '',
      cityPointTime: json['CityPointTime'] ?? '',
    );
  }
}

class DroppingPoint {
  final int cityPointIndex;
  final String cityPointLocation;
  final String cityPointName;
  final String cityPointTime;

  DroppingPoint({
    required this.cityPointIndex,
    required this.cityPointLocation,
    required this.cityPointName,
    required this.cityPointTime,
  });

  factory DroppingPoint.fromJson(Map<String, dynamic> json) {
    return DroppingPoint(
      cityPointIndex: json['CityPointIndex'] ?? 0,
      cityPointLocation: json['CityPointLocation'] ?? '',
      cityPointName: json['CityPointName'] ?? '',
      cityPointTime: json['CityPointTime'] ?? '',
    );
  }
}

class BusPrice {
  final String currencyCode;
  final double basePrice;
  final double tax;
  final double otherCharges;
  final double discount;
  final double publishedPrice;
  final int publishedPriceRoundedOff;
  final double offeredPrice;
  final int offeredPriceRoundedOff;
  final double agentCommission;
  final double agentMarkUp;
  final double tds;
  final GST gst;

  BusPrice({
    required this.currencyCode,
    required this.basePrice,
    required this.tax,
    required this.otherCharges,
    required this.discount,
    required this.publishedPrice,
    required this.publishedPriceRoundedOff,
    required this.offeredPrice,
    required this.offeredPriceRoundedOff,
    required this.agentCommission,
    required this.agentMarkUp,
    required this.tds,
    required this.gst,
  });

  factory BusPrice.fromJson(Map<String, dynamic> json) {
    return BusPrice(
      currencyCode: json['CurrencyCode'] ?? 'INR',
      basePrice: json['BasePrice']?.toDouble() ?? 0.0,
      tax: json['Tax']?.toDouble() ?? 0.0,
      otherCharges: json['OtherCharges']?.toDouble() ?? 0.0,
      discount: json['Discount']?.toDouble() ?? 0.0,
      publishedPrice: json['PublishedPrice']?.toDouble() ?? 0.0,
      publishedPriceRoundedOff: json['PublishedPriceRoundedOff'] ?? 0,
      offeredPrice: json['OfferedPrice']?.toDouble() ?? 0.0,
      offeredPriceRoundedOff: json['OfferedPriceRoundedOff'] ?? 0,
      agentCommission: json['AgentCommission']?.toDouble() ?? 0.0,
      agentMarkUp: json['AgentMarkUp']?.toDouble() ?? 0.0,
      tds: json['TDS']?.toDouble() ?? 0.0,
      gst: GST.fromJson(json['GST'] ?? {}),
    );
  }
}

class GST {
  final double cgstAmount;
  final double cgstRate;
  final double cessAmount;
  final double cessRate;
  final double igstAmount;
  final double igstRate;
  final double sgstAmount;
  final double sgstRate;
  final double taxableAmount;

  GST({
    required this.cgstAmount,
    required this.cgstRate,
    required this.cessAmount,
    required this.cessRate,
    required this.igstAmount,
    required this.igstRate,
    required this.sgstAmount,
    required this.sgstRate,
    required this.taxableAmount,
  });

  factory GST.fromJson(Map<String, dynamic> json) {
    return GST(
      cgstAmount: json['CGSTAmount']?.toDouble() ?? 0.0,
      cgstRate: json['CGSTRate']?.toDouble() ?? 0.0,
      cessAmount: json['CessAmount']?.toDouble() ?? 0.0,
      cessRate: json['CessRate']?.toDouble() ?? 0.0,
      igstAmount: json['IGSTAmount']?.toDouble() ?? 0.0,
      igstRate: json['IGSTRate']?.toDouble() ?? 0.0,
      sgstAmount: json['SGSTAmount']?.toDouble() ?? 0.0,
      sgstRate: json['SGSTRate']?.toDouble() ?? 0.0,
      taxableAmount: json['TaxableAmount']?.toDouble() ?? 0.0,
    );
  }
}

class CancellationPolicy {
  final double cancellationCharge;
  final int cancellationChargeType;
  final String policyString;
  final String timeBeforeDept;
  final String fromDate;
  final String toDate;

  CancellationPolicy({
    required this.cancellationCharge,
    required this.cancellationChargeType,
    required this.policyString,
    required this.timeBeforeDept,
    required this.fromDate,
    required this.toDate,
  });

  factory CancellationPolicy.fromJson(Map<String, dynamic> json) {
    return CancellationPolicy(
      cancellationCharge: json['CancellationCharge']?.toDouble() ?? 0.0,
      cancellationChargeType: json['CancellationChargeType'] ?? 0,
      policyString: json['PolicyString'] ?? '',
      timeBeforeDept: json['TimeBeforeDept'] ?? '',
      fromDate: json['FromDate'] ?? '',
      toDate: json['ToDate'] ?? '',
    );
  }
}
