// bus_seat_layout_model.dart
import 'dart:convert';

BusSeatLayoutResponse busSeatLayoutResponseFromJson(String str) =>
    BusSeatLayoutResponse.fromJson(json.decode(str));

String busSeatLayoutResponseToJson(BusSeatLayoutResponse data) =>
    json.encode(data.toJson());

class BusSeatLayoutResponse {
  final GetBusSeatLayOutResult getBusSeatLayOutResult;
  final double appCharge;

  BusSeatLayoutResponse({
    required this.getBusSeatLayOutResult,
    required this.appCharge,
  });

  factory BusSeatLayoutResponse.fromJson(Map<String, dynamic> json) =>
      BusSeatLayoutResponse(
        getBusSeatLayOutResult:
            GetBusSeatLayOutResult.fromJson(json["GetBusSeatLayOutResult"]),
        appCharge: (json["APPCharge"] ?? 0).toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "GetBusSeatLayOutResult": getBusSeatLayOutResult.toJson(),
        "APPCharge": appCharge,
      };
}

class GetBusSeatLayOutResult {
  final int responseStatus;
  final ErrorInfo error;
  final String traceId;
  final SeatLayoutDetails seatLayoutDetails;

  GetBusSeatLayOutResult({
    required this.responseStatus,
    required this.error,
    required this.traceId,
    required this.seatLayoutDetails,
  });

  factory GetBusSeatLayOutResult.fromJson(Map<String, dynamic> json) =>
      GetBusSeatLayOutResult(
        responseStatus: json["ResponseStatus"] ?? 0,
        error: ErrorInfo.fromJson(json["Error"] ?? {}),
        traceId: json["TraceId"] ?? "",
        seatLayoutDetails:
            SeatLayoutDetails.fromJson(json["SeatLayoutDetails"] ?? {}),
      );

  Map<String, dynamic> toJson() => {
        "ResponseStatus": responseStatus,
        "Error": error.toJson(),
        "TraceId": traceId,
        "SeatLayoutDetails": seatLayoutDetails.toJson(),
      };
}

class ErrorInfo {
  final int errorCode;
  final String errorMessage;

  ErrorInfo({
    required this.errorCode,
    required this.errorMessage,
  });

  factory ErrorInfo.fromJson(Map<String, dynamic> json) => ErrorInfo(
        errorCode: json["ErrorCode"] ?? 0,
        errorMessage: json["ErrorMessage"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "ErrorCode": errorCode,
        "ErrorMessage": errorMessage,
      };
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

  factory SeatLayoutDetails.fromJson(Map<String, dynamic> json) =>
      SeatLayoutDetails(
        availableSeats: json["AvailableSeats"] ?? "",
        htmlLayout: json["HTMLLayout"] ?? "",
        seatLayout: SeatLayout.fromJson(json["SeatLayout"] ?? {}),
      );

  Map<String, dynamic> toJson() => {
        "AvailableSeats": availableSeats,
        "HTMLLayout": htmlLayout,
        "SeatLayout": seatLayout.toJson(),
      };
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

  factory SeatLayout.fromJson(Map<String, dynamic> json) => SeatLayout(
        noOfColumns: json["NoOfColumns"] ?? 0,
        noOfRows: json["NoOfRows"] ?? 0,
        seatDetails: (json["SeatDetails"] as List? ?? [])
            .map((x) => (x as List)
                .map((e) => SeatDetail.fromJson(e as Map<String, dynamic>))
                .toList())
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        "NoOfColumns": noOfColumns,
        "NoOfRows": noOfRows,
        "SeatDetails": List<dynamic>.from(seatDetails
            .map((x) => List<dynamic>.from(x.map((e) => e.toJson())))),
      };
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

  factory SeatDetail.fromJson(Map<String, dynamic> json) => SeatDetail(
        columnNo: json["ColumnNo"] ?? "",
        height: json["Height"] ?? 0,
        isLadiesSeat: json["IsLadiesSeat"] ?? false,
        isMalesSeat: json["IsMalesSeat"] ?? false,
        isUpper: json["IsUpper"] ?? false,
        rowNo: json["RowNo"] ?? "",
        seatFare: (json["SeatFare"] ?? 0).toDouble(),
        seatIndex: json["SeatIndex"] ?? 0,
        seatName: json["SeatName"] ?? "",
        seatStatus: json["SeatStatus"] ?? false,
        seatType: json["SeatType"] ?? 0,
        width: json["Width"] ?? 0,
        price: Price.fromJson(json["Price"] ?? {}),
      );

  Map<String, dynamic> toJson() => {
        "ColumnNo": columnNo,
        "Height": height,
        "IsLadiesSeat": isLadiesSeat,
        "IsMalesSeat": isMalesSeat,
        "IsUpper": isUpper,
        "RowNo": rowNo,
        "SeatFare": seatFare,
        "SeatIndex": seatIndex,
        "SeatName": seatName,
        "SeatStatus": seatStatus,
        "SeatType": seatType,
        "Width": width,
        "Price": price.toJson(),
      };
}

class Price {
  final String currencyCode;
  final double basePrice;
  final double tax;
  final double otherCharges;
  final double discount;
  final double publishedPrice;
  final double publishedPriceRoundedOff;
  final double offeredPrice;
  final double offeredPriceRoundedOff;
  final double agentCommission;
  final double agentMarkUp;
  final double tds;
  final Gst gst;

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

  factory Price.fromJson(Map<String, dynamic> json) => Price(
        currencyCode: json["CurrencyCode"] ?? "",
        basePrice: (json["BasePrice"] ?? 0).toDouble(),
        tax: (json["Tax"] ?? 0).toDouble(),
        otherCharges: (json["OtherCharges"] ?? 0).toDouble(),
        discount: (json["Discount"] ?? 0).toDouble(),
        publishedPrice: (json["PublishedPrice"] ?? 0).toDouble(),
        publishedPriceRoundedOff:
            (json["PublishedPriceRoundedOff"] ?? 0).toDouble(),
        offeredPrice: (json["OfferedPrice"] ?? 0).toDouble(),
        offeredPriceRoundedOff:
            (json["OfferedPriceRoundedOff"] ?? 0).toDouble(),
        agentCommission: (json["AgentCommission"] ?? 0).toDouble(),
        agentMarkUp: (json["AgentMarkUp"] ?? 0).toDouble(),
        tds: (json["TDS"] ?? 0).toDouble(),
        gst: Gst.fromJson(json["GST"] ?? {}),
      );

  Map<String, dynamic> toJson() => {
        "CurrencyCode": currencyCode,
        "BasePrice": basePrice,
        "Tax": tax,
        "OtherCharges": otherCharges,
        "Discount": discount,
        "PublishedPrice": publishedPrice,
        "PublishedPriceRoundedOff": publishedPriceRoundedOff,
        "OfferedPrice": offeredPrice,
        "OfferedPriceRoundedOff": offeredPriceRoundedOff,
        "AgentCommission": agentCommission,
        "AgentMarkUp": agentMarkUp,
        "TDS": tds,
        "GST": gst.toJson(),
      };
}

class Gst {
  final double cgstAmount;
  final double cgstRate;
  final double cessAmount;
  final double cessRate;
  final double igstAmount;
  final double igstRate;
  final double sgstAmount;
  final double sgstRate;
  final double taxableAmount;

  Gst({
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

  factory Gst.fromJson(Map<String, dynamic> json) => Gst(
        cgstAmount: (json["CGSTAmount"] ?? 0).toDouble(),
        cgstRate: (json["CGSTRate"] ?? 0).toDouble(),
        cessAmount: (json["CessAmount"] ?? 0).toDouble(),
        cessRate: (json["CessRate"] ?? 0).toDouble(),
        igstAmount: (json["IGSTAmount"] ?? 0).toDouble(),
        igstRate: (json["IGSTRate"] ?? 0).toDouble(),
        sgstAmount: (json["SGSTAmount"] ?? 0).toDouble(),
        sgstRate: (json["SGSTRate"] ?? 0).toDouble(),
        taxableAmount: (json["TaxableAmount"] ?? 0).toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "CGSTAmount": cgstAmount,
        "CGSTRate": cgstRate,
        "CessAmount": cessAmount,
        "CessRate": cessRate,
        "IGSTAmount": igstAmount,
        "IGSTRate": igstRate,
        "SGSTAmount": sgstAmount,
        "SGSTRate": sgstRate,
        "TaxableAmount": taxableAmount,
      };
}
