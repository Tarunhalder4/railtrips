class SeatLayoutResponse {
  final GetBusSeatLayoutResult getBusSeatLayoutResult;

  SeatLayoutResponse({
    required this.getBusSeatLayoutResult,
  });

  factory SeatLayoutResponse.fromJson(Map<String, dynamic> json) {
    return SeatLayoutResponse(
      getBusSeatLayoutResult:
          GetBusSeatLayoutResult.fromJson(json['GetBusSeatLayOutResult']),
    );
  }
}

class GetBusSeatLayoutResult {
  final int responseStatus;
  final Error error;
  final String traceId;
  final SeatLayoutDetails seatLayoutDetails;

  GetBusSeatLayoutResult({
    required this.responseStatus,
    required this.error,
    required this.traceId,
    required this.seatLayoutDetails,
  });

  factory GetBusSeatLayoutResult.fromJson(Map<String, dynamic> json) {
    return GetBusSeatLayoutResult(
      responseStatus: json['ResponseStatus'],
      error: Error.fromJson(json['Error']),
      traceId: json['TraceId'],
      seatLayoutDetails: SeatLayoutDetails.fromJson(json['SeatLayoutDetails']),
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

class SeatLayoutDetails {
  final String availableSeats;
  final String htmlLayout;
  final SeatLayout seatLayout;

  SeatLayoutDetails({
    required this.availableSeats,
    required this.htmlLayout,
    required this.seatLayout,
  });

  factory SeatLayoutDetails.fromJson(Map<String, dynamic> json) {
    return SeatLayoutDetails(
      availableSeats: json['AvailableSeats'],
      htmlLayout: json['HTMLLayout'],
      seatLayout: SeatLayout.fromJson(json['SeatLayout']),
    );
  }
}

class SeatLayout {
  final int noOfColumns;
  final int noOfRows;
  final List<List<SeatDetail>> seatDetails;

  SeatLayout({
    required this.noOfColumns,
    required this.noOfRows,
    required this.seatDetails,
  });

  factory SeatLayout.fromJson(Map<String, dynamic> json) {
    List<List<SeatDetail>> seatDetailsList = [];
    if (json['SeatDetails'] != null) {
      for (var row in json['SeatDetails']) {
        List<SeatDetail> rowSeats = [];
        for (var seat in row) {
          rowSeats.add(SeatDetail.fromJson(seat));
        }
        seatDetailsList.add(rowSeats);
      }
    }

    return SeatLayout(
      noOfColumns: json['NoOfColumns'],
      noOfRows: json['NoOfRows'],
      seatDetails: seatDetailsList,
    );
  }
}

class SeatDetail {
  final String columnNo;
  final int height;
  final bool isLadiesSeat;
  final bool isMalesSeat;
  final bool isUpper;
  final String rowNo;
  final double seatFare;
  final int seatIndex;
  final String seatName;
  final bool seatStatus;
  final int seatType;
  final int width;
  final Price price;

  SeatDetail({
    required this.columnNo,
    required this.height,
    required this.isLadiesSeat,
    required this.isMalesSeat,
    required this.isUpper,
    required this.rowNo,
    required this.seatFare,
    required this.seatIndex,
    required this.seatName,
    required this.seatStatus,
    required this.seatType,
    required this.width,
    required this.price,
  });

  factory SeatDetail.fromJson(Map<String, dynamic> json) {
    return SeatDetail(
      columnNo: json['ColumnNo'],
      height: json['Height'],
      isLadiesSeat: json['IsLadiesSeat'],
      isMalesSeat: json['IsMalesSeat'],
      isUpper: json['IsUpper'],
      rowNo: json['RowNo'],
      seatFare: json['SeatFare'].toDouble(),
      seatIndex: json['SeatIndex'],
      seatName: json['SeatName'],
      seatStatus: json['SeatStatus'],
      seatType: json['SeatType'],
      width: json['Width'],
      price: Price.fromJson(json['Price']),
    );
  }
}

class Price {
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

  Price({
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

  factory Price.fromJson(Map<String, dynamic> json) {
    return Price(
      currencyCode: json['CurrencyCode'],
      basePrice: json['BasePrice'].toDouble(),
      tax: json['Tax'].toDouble(),
      otherCharges: json['OtherCharges'].toDouble(),
      discount: json['Discount'].toDouble(),
      publishedPrice: json['PublishedPrice'].toDouble(),
      publishedPriceRoundedOff: json['PublishedPriceRoundedOff'],
      offeredPrice: json['OfferedPrice'].toDouble(),
      offeredPriceRoundedOff: json['OfferedPriceRoundedOff'],
      agentCommission: json['AgentCommission'].toDouble(),
      agentMarkUp: json['AgentMarkUp'].toDouble(),
      tds: json['TDS'].toDouble(),
      gst: GST.fromJson(json['GST']),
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
      cgstAmount: json['CGSTAmount'].toDouble(),
      cgstRate: json['CGSTRate'].toDouble(),
      cessAmount: json['CessAmount'].toDouble(),
      cessRate: json['CessRate'].toDouble(),
      igstAmount: json['IGSTAmount'].toDouble(),
      igstRate: json['IGSTRate'].toDouble(),
      sgstAmount: json['SGSTAmount'].toDouble(),
      sgstRate: json['SGSTRate'].toDouble(),
      taxableAmount: json['TaxableAmount'].toDouble(),
    );
  }
}
