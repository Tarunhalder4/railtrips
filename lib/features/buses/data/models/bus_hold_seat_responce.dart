import 'dart:convert';

BusHoldSeatResponse busHoldSeatResponseFromJson(String str) =>
    BusHoldSeatResponse.fromJson(json.decode(str));

String busHoldSeatResponseToJson(BusHoldSeatResponse data) =>
    json.encode(data.toJson());

class BusHoldSeatResponse {
  final BusHoldSeatResult? blockResult;
  final String? refNum;

  BusHoldSeatResponse({
    this.blockResult,
    this.refNum,
  });

  factory BusHoldSeatResponse.fromJson(Map<String, dynamic> json) =>
      BusHoldSeatResponse(
        blockResult: json["BlockResult"] == null
            ? null
            : BusHoldSeatResult.fromJson(json["BlockResult"]),
        refNum: json["ref_num"],
      );

  Map<String, dynamic> toJson() => {
        "BlockResult": blockResult?.toJson(),
        "ref_num": refNum,
      };
}

class BusHoldSeatResult {
  final bool? isPriceChanged;
  final int? responseStatus;
  final HoldSeatError? error;
  final String? arrivalTime;
  final String? busType;
  final String? departureTime;
  final String? serviceName;
  final String? traceId;
  final String? travelName;
  final BoardingPointDetails? boardingPointDetails;
  final List<CancelPolicy>? cancelPolicy;
  final DroppingPointDetails? droppingPointDetails;
  final List<BusPassenger>? passenger;

  BusHoldSeatResult({
    this.isPriceChanged,
    this.responseStatus,
    this.error,
    this.arrivalTime,
    this.busType,
    this.departureTime,
    this.serviceName,
    this.traceId,
    this.travelName,
    this.boardingPointDetails,
    this.cancelPolicy,
    this.droppingPointDetails,
    this.passenger,
  });

  factory BusHoldSeatResult.fromJson(Map<String, dynamic> json) =>
      BusHoldSeatResult(
        isPriceChanged: json["IsPriceChanged"],
        responseStatus: json["ResponseStatus"],
        error: json["Error"] == null
            ? null
            : HoldSeatError.fromJson(json["Error"]),
        arrivalTime: json["ArrivalTime"],
        busType: json["BusType"],
        departureTime: json["DepartureTime"],
        serviceName: json["ServiceName"],
        traceId: json["TraceId"],
        travelName: json["TravelName"],
        boardingPointDetails: json["BoardingPointdetails"] == null
            ? null
            : BoardingPointDetails.fromJson(json["BoardingPointdetails"]),
        cancelPolicy: json["CancelPolicy"] == null
            ? []
            : List<CancelPolicy>.from(
                json["CancelPolicy"].map((x) => CancelPolicy.fromJson(x))),
        droppingPointDetails: json["DropingPointdetails"] == null
            ? null
            : DroppingPointDetails.fromJson(json["DropingPointdetails"]),
        passenger: json["Passenger"] == null
            ? []
            : List<BusPassenger>.from(
                json["Passenger"].map((x) => BusPassenger.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "IsPriceChanged": isPriceChanged,
        "ResponseStatus": responseStatus,
        "Error": error?.toJson(),
        "ArrivalTime": arrivalTime,
        "BusType": busType,
        "DepartureTime": departureTime,
        "ServiceName": serviceName,
        "TraceId": traceId,
        "TravelName": travelName,
        "BoardingPointdetails": boardingPointDetails?.toJson(),
        "CancelPolicy": cancelPolicy == null
            ? []
            : List<dynamic>.from(cancelPolicy!.map((x) => x.toJson())),
        "DropingPointdetails": droppingPointDetails?.toJson(),
        "Passenger": passenger == null
            ? []
            : List<dynamic>.from(passenger!.map((x) => x.toJson())),
      };
}

class BoardingPointDetails {
  final String? cityPointAddress;
  final String? cityPointContactNumber;
  final int? cityPointIndex;
  final String? cityPointLandmark;
  final String? cityPointLocation;
  final String? cityPointName;
  final String? cityPointTime;

  BoardingPointDetails({
    this.cityPointAddress,
    this.cityPointContactNumber,
    this.cityPointIndex,
    this.cityPointLandmark,
    this.cityPointLocation,
    this.cityPointName,
    this.cityPointTime,
  });

  factory BoardingPointDetails.fromJson(Map<String, dynamic> json) =>
      BoardingPointDetails(
        cityPointAddress: json["CityPointAddress"],
        cityPointContactNumber: json["CityPointContactNumber"],
        cityPointIndex: json["CityPointIndex"] != null
            ? (json["CityPointIndex"] is int
                ? json["CityPointIndex"]
                : (json["CityPointIndex"] as num).toInt())
            : null,
        cityPointLandmark: json["CityPointLandmark"],
        cityPointLocation: json["CityPointLocation"],
        cityPointName: json["CityPointName"],
        cityPointTime: json["CityPointTime"],
      );

  Map<String, dynamic> toJson() => {
        "CityPointAddress": cityPointAddress,
        "CityPointContactNumber": cityPointContactNumber,
        "CityPointIndex": cityPointIndex,
        "CityPointLandmark": cityPointLandmark,
        "CityPointLocation": cityPointLocation,
        "CityPointName": cityPointName,
        "CityPointTime": cityPointTime,
      };
}

class CancelPolicy {
  final int? cancellationCharge;
  final int? cancellationChargeType;
  final String? policyString;
  final String? timeBeforeDept;
  final String? fromDate;
  final String? toDate;

  CancelPolicy({
    this.cancellationCharge,
    this.cancellationChargeType,
    this.policyString,
    this.timeBeforeDept,
    this.fromDate,
    this.toDate,
  });

  factory CancelPolicy.fromJson(Map<String, dynamic> json) => CancelPolicy(
        cancellationCharge: json["CancellationCharge"] != null
            ? (json["CancellationCharge"] is int
                ? json["CancellationCharge"]
                : (json["CancellationCharge"] as num).toInt())
            : null,
        cancellationChargeType: json["CancellationChargeType"] != null
            ? (json["CancellationChargeType"] is int
                ? json["CancellationChargeType"]
                : (json["CancellationChargeType"] as num).toInt())
            : null,
        policyString: json["PolicyString"],
        timeBeforeDept: json["TimeBeforeDept"],
        fromDate: json["FromDate"],
        toDate: json["ToDate"],
      );

  Map<String, dynamic> toJson() => {
        "CancellationCharge": cancellationCharge,
        "CancellationChargeType": cancellationChargeType,
        "PolicyString": policyString,
        "TimeBeforeDept": timeBeforeDept,
        "FromDate": fromDate,
        "ToDate": toDate,
      };
}

class DroppingPointDetails {
  final int? cityPointIndex;
  final String? cityPointLocation;
  final String? cityPointName;
  final String? cityPointTime;

  DroppingPointDetails({
    this.cityPointIndex,
    this.cityPointLocation,
    this.cityPointName,
    this.cityPointTime,
  });

  factory DroppingPointDetails.fromJson(Map<String, dynamic> json) =>
      DroppingPointDetails(
        cityPointIndex: json["CityPointIndex"] != null
            ? (json["CityPointIndex"] is int
                ? json["CityPointIndex"]
                : (json["CityPointIndex"] as num).toInt())
            : null,
        cityPointLocation: json["CityPointLocation"],
        cityPointName: json["CityPointName"],
        cityPointTime: json["CityPointTime"],
      );

  Map<String, dynamic> toJson() => {
        "CityPointIndex": cityPointIndex,
        "CityPointLocation": cityPointLocation,
        "CityPointName": cityPointName,
        "CityPointTime": cityPointTime,
      };
}

class HoldSeatError {
  final int? errorCode;
  final String? errorMessage;

  HoldSeatError({
    this.errorCode,
    this.errorMessage,
  });

  factory HoldSeatError.fromJson(Map<String, dynamic> json) => HoldSeatError(
        errorCode: json["ErrorCode"] != null
            ? (json["ErrorCode"] is int
                ? json["ErrorCode"]
                : (json["ErrorCode"] as num).toInt())
            : null,
        errorMessage: json["ErrorMessage"],
      );

  Map<String, dynamic> toJson() => {
        "ErrorCode": errorCode,
        "ErrorMessage": errorMessage,
      };
}

class BusPassenger {
  final bool? leadPassenger;
  final String? title;
  final String? address;
  final int? age;
  final String? city;
  final String? email;
  final String? firstName;
  final int? gender;
  final String? idNumber;
  final String? idType;
  final String? lastName;
  final String? phoneNo;
  final BusSeat? seat;
  final String? state;

  BusPassenger({
    this.leadPassenger,
    this.title,
    this.address,
    this.age,
    this.city,
    this.email,
    this.firstName,
    this.gender,
    this.idNumber,
    this.idType,
    this.lastName,
    this.phoneNo,
    this.seat,
    this.state,
  });

  factory BusPassenger.fromJson(Map<String, dynamic> json) => BusPassenger(
        leadPassenger: json["LeadPassenger"],
        title: json["Title"],
        address: json["Address"],
        age: json["Age"] != null
            ? (json["Age"] is int ? json["Age"] : (json["Age"] as num).toInt())
            : null,
        city: json["City"],
        email: json["Email"],
        firstName: json["FirstName"],
        gender: json["Gender"] != null
            ? (json["Gender"] is int
                ? json["Gender"]
                : (json["Gender"] as num).toInt())
            : null,
        idNumber: json["IdNumber"],
        idType: json["IdType"],
        lastName: json["LastName"],
        phoneNo: json["Phoneno"],
        seat: json["Seat"] == null ? null : BusSeat.fromJson(json["Seat"]),
        state: json["State"],
      );

  Map<String, dynamic> toJson() => {
        "LeadPassenger": leadPassenger,
        "Title": title,
        "Address": address,
        "Age": age,
        "City": city,
        "Email": email,
        "FirstName": firstName,
        "Gender": gender,
        "IdNumber": idNumber,
        "IdType": idType,
        "LastName": lastName,
        "Phoneno": phoneNo,
        "Seat": seat?.toJson(),
        "State": state,
      };
}

class BusSeat {
  final String? columnNo;
  final int? height;
  final bool? isLadiesSeat;
  final bool? isMalesSeat;
  final bool? isUpper;
  final String? rowNo;
  final int? seatFare;
  final int? seatIndex;
  final String? seatName;
  final bool? seatStatus;
  final int? seatType;
  final int? width;
  final SeatPrice? price;

  BusSeat({
    this.columnNo,
    this.height,
    this.isLadiesSeat,
    this.isMalesSeat,
    this.isUpper,
    this.rowNo,
    this.seatFare,
    this.seatIndex,
    this.seatName,
    this.seatStatus,
    this.seatType,
    this.width,
    this.price,
  });

  factory BusSeat.fromJson(Map<String, dynamic> json) => BusSeat(
        columnNo: json["ColumnNo"],
        height: json["Height"] != null
            ? (json["Height"] is int
                ? json["Height"]
                : (json["Height"] as num).toInt())
            : null,
        isLadiesSeat: json["IsLadiesSeat"],
        isMalesSeat: json["IsMalesSeat"],
        isUpper: json["IsUpper"],
        rowNo: json["RowNo"],
        seatFare: json["SeatFare"] != null
            ? (json["SeatFare"] is int
                ? json["SeatFare"]
                : (json["SeatFare"] as num).toInt())
            : null,
        seatIndex: json["SeatIndex"] != null
            ? (json["SeatIndex"] is int
                ? json["SeatIndex"]
                : (json["SeatIndex"] as num).toInt())
            : null,
        seatName: json["SeatName"],
        seatStatus: json["SeatStatus"],
        seatType: json["SeatType"] != null
            ? (json["SeatType"] is int
                ? json["SeatType"]
                : (json["SeatType"] as num).toInt())
            : null,
        width: json["Width"] != null
            ? (json["Width"] is int
                ? json["Width"]
                : (json["Width"] as num).toInt())
            : null,
        price: json["Price"] == null ? null : SeatPrice.fromJson(json["Price"]),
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
        "Price": price?.toJson(),
      };
}

class SeatPrice {
  final String? currencyCode;
  final int? basePrice;
  final int? tax;
  final int? otherCharges;
  final int? discount;
  final int? publishedPrice;
  final int? publishedPriceRoundedOff;
  final int? offeredPrice;
  final int? offeredPriceRoundedOff;
  final int? agentCommission;
  final int? agentMarkUp;
  final int? tds;
  final GstDetails? gst;

  SeatPrice({
    this.currencyCode,
    this.basePrice,
    this.tax,
    this.otherCharges,
    this.discount,
    this.publishedPrice,
    this.publishedPriceRoundedOff,
    this.offeredPrice,
    this.offeredPriceRoundedOff,
    this.agentCommission,
    this.agentMarkUp,
    this.tds,
    this.gst,
  });

  factory SeatPrice.fromJson(Map<String, dynamic> json) => SeatPrice(
        currencyCode: json["CurrencyCode"],
        basePrice: json["BasePrice"] != null
            ? (json["BasePrice"] is int
                ? json["BasePrice"]
                : (json["BasePrice"] as num).toInt())
            : null,
        tax: json["Tax"] != null
            ? (json["Tax"] is int ? json["Tax"] : (json["Tax"] as num).toInt())
            : null,
        otherCharges: json["OtherCharges"] != null
            ? (json["OtherCharges"] is int
                ? json["OtherCharges"]
                : (json["OtherCharges"] as num).toInt())
            : null,
        discount: json["Discount"] != null
            ? (json["Discount"] is int
                ? json["Discount"]
                : (json["Discount"] as num).toInt())
            : null,
        publishedPrice: json["PublishedPrice"] != null
            ? (json["PublishedPrice"] is int
                ? json["PublishedPrice"]
                : (json["PublishedPrice"] as num).toInt())
            : null,
        publishedPriceRoundedOff: json["PublishedPriceRoundedOff"] != null
            ? (json["PublishedPriceRoundedOff"] is int
                ? json["PublishedPriceRoundedOff"]
                : (json["PublishedPriceRoundedOff"] as num).toInt())
            : null,
        offeredPrice: json["OfferedPrice"] != null
            ? (json["OfferedPrice"] is int
                ? json["OfferedPrice"]
                : (json["OfferedPrice"] as num).toInt())
            : null,
        offeredPriceRoundedOff: json["OfferedPriceRoundedOff"] != null
            ? (json["OfferedPriceRoundedOff"] is int
                ? json["OfferedPriceRoundedOff"]
                : (json["OfferedPriceRoundedOff"] as num).toInt())
            : null,
        agentCommission: json["AgentCommission"] != null
            ? (json["AgentCommission"] is int
                ? json["AgentCommission"]
                : (json["AgentCommission"] as num).toInt())
            : null,
        agentMarkUp: json["AgentMarkUp"] != null
            ? (json["AgentMarkUp"] is int
                ? json["AgentMarkUp"]
                : (json["AgentMarkUp"] as num).toInt())
            : null,
        tds: json["TDS"] != null
            ? (json["TDS"] is int ? json["TDS"] : (json["TDS"] as num).toInt())
            : null,
        gst: json["GST"] == null ? null : GstDetails.fromJson(json["GST"]),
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
        "GST": gst?.toJson(),
      };
}

class GstDetails {
  final int? cgstAmount;
  final int? cgstRate;
  final int? cessAmount;
  final int? cessRate;
  final int? igstAmount;
  final int? igstRate;
  final int? sgstAmount;
  final int? sgstRate;
  final int? taxableAmount;

  GstDetails({
    this.cgstAmount,
    this.cgstRate,
    this.cessAmount,
    this.cessRate,
    this.igstAmount,
    this.igstRate,
    this.sgstAmount,
    this.sgstRate,
    this.taxableAmount,
  });

  factory GstDetails.fromJson(Map<String, dynamic> json) => GstDetails(
        cgstAmount: json["CGSTAmount"] != null
            ? (json["CGSTAmount"] is int
                ? json["CGSTAmount"]
                : (json["CGSTAmount"] as num).toInt())
            : null,
        cgstRate: json["CGSTRate"] != null
            ? (json["CGSTRate"] is int
                ? json["CGSTRate"]
                : (json["CGSTRate"] as num).toInt())
            : null,
        cessAmount: json["CessAmount"] != null
            ? (json["CessAmount"] is int
                ? json["CessAmount"]
                : (json["CessAmount"] as num).toInt())
            : null,
        cessRate: json["CessRate"] != null
            ? (json["CessRate"] is int
                ? json["CessRate"]
                : (json["CessRate"] as num).toInt())
            : null,
        igstAmount: json["IGSTAmount"] != null
            ? (json["IGSTAmount"] is int
                ? json["IGSTAmount"]
                : (json["IGSTAmount"] as num).toInt())
            : null,
        igstRate: json["IGSTRate"] != null
            ? (json["IGSTRate"] is int
                ? json["IGSTRate"]
                : (json["IGSTRate"] as num).toInt())
            : null,
        sgstAmount: json["SGSTAmount"] != null
            ? (json["SGSTAmount"] is int
                ? json["SGSTAmount"]
                : (json["SGSTAmount"] as num).toInt())
            : null,
        sgstRate: json["SGSTRate"] != null
            ? (json["SGSTRate"] is int
                ? json["SGSTRate"]
                : (json["SGSTRate"] as num).toInt())
            : null,
        taxableAmount: json["TaxableAmount"] != null
            ? (json["TaxableAmount"] is int
                ? json["TaxableAmount"]
                : (json["TaxableAmount"] as num).toInt())
            : null,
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
