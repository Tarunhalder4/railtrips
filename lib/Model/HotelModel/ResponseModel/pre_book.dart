import 'dart:convert';

PreBook preBookFromJson(String str) => PreBook.fromJson(json.decode(str));
String preBookToJson(PreBook data) => json.encode(data.toJson());

class PreBook {
    PreBook({
        required this.status,
        required this.hotelResult,
        required this.validationInfo,
    });

    Status status;
    List<HotelResult> hotelResult;
    ValidationInfo validationInfo;

    factory PreBook.fromJson(Map<String, dynamic> json) => PreBook(
        status: Status.fromJson(json["Status"] ?? {}),
        hotelResult: json["HotelResult"] == null
            ? []
            : List<HotelResult>.from(
            json["HotelResult"].map((x) => HotelResult.fromJson(x))),
        validationInfo: ValidationInfo.fromJson(json["ValidationInfo"] ?? {}),
    );

    Map<String, dynamic> toJson() => {
        "Status": status.toJson(),
        "HotelResult": List<dynamic>.from(hotelResult.map((x) => x.toJson())),
        "ValidationInfo": validationInfo.toJson(),
    };
}

class HotelResult {
    HotelResult({
        required this.hotelCode,
        required this.currency,
        required this.rateConditions,
        required this.rooms,
    });

    String hotelCode;
    String currency;
    List<String> rateConditions;
    List<Room> rooms;

    factory HotelResult.fromJson(Map<String, dynamic> json) => HotelResult(
        hotelCode: json["HotelCode"] ?? "",
        currency: json["Currency"] ?? "",
        rateConditions: json["RateConditions"] == null
            ? []
            : List<String>.from(json["RateConditions"].map((x) => x)),
        rooms: json["Rooms"] == null
            ? []
            : List<Room>.from(json["Rooms"].map((x) => Room.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "HotelCode": hotelCode,
        "Currency": currency,
        "RateConditions": List<dynamic>.from(rateConditions.map((x) => x)),
        "Rooms": List<dynamic>.from(rooms.map((x) => x.toJson())),
    };
}

class Room {
    Room({
        required this.bookingCode,
        required this.inclusion,
        required this.isRefundable,
        required this.cancelPolicies,
        required this.withTransfers,
        required this.name,
        required this.dayRates,
        required this.totalFare,
        required this.totalTax,
        required this.netAmount,
        required this.netTax,
        required this.mealType,
        required this.priceBreakUp,
        required this.lastCancellationDeadline,
        required this.amenities,
    });

    String bookingCode;
    String inclusion;
    bool isRefundable;
    List<CancelPolicy> cancelPolicies;
    bool withTransfers;
    List<String> name;
    List<List<DayRate>> dayRates;
    double totalFare;
    double totalTax;
    double netAmount;
    double netTax;
    String mealType;
    List<PriceBreakUp> priceBreakUp;
    String lastCancellationDeadline;
    List<String> amenities;

    factory Room.fromJson(Map<String, dynamic> json) => Room(
        bookingCode: json["BookingCode"] ?? "",
        inclusion: json["Inclusion"] ?? "",
        isRefundable: json["IsRefundable"] ?? false,
        cancelPolicies: json["CancelPolicies"] == null
            ? []
            : List<CancelPolicy>.from(json["CancelPolicies"]
            .map((x) => CancelPolicy.fromJson(x))),
        withTransfers: json["WithTransfers"] ?? false,
        name: json["Name"] == null
            ? []
            : List<String>.from(json["Name"].map((x) => x)),
        dayRates: json["DayRates"] == null
            ? []
            : List<List<DayRate>>.from(
            json["DayRates"].map((x) => List<DayRate>.from(
                x.map((x) => DayRate.fromJson(x))))),
        totalFare: (json["TotalFare"] ?? 0).toDouble(),
        totalTax: (json["TotalTax"] ?? 0).toDouble(),
        netAmount: (json["NetAmount"] ?? 0).toDouble(),
        netTax: (json["NetTax"] ?? 0).toDouble(),
        mealType: json["MealType"] ?? "",
        priceBreakUp: json["PriceBreakUp"] == null
            ? []
            : List<PriceBreakUp>.from(
            json["PriceBreakUp"].map((x) => PriceBreakUp.fromJson(x))),
        lastCancellationDeadline: json["LastCancellationDeadline"] ?? "",
        amenities: json["Amenities"] == null
            ? []
            : List<String>.from(json["Amenities"].map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "BookingCode": bookingCode,
        "Inclusion": inclusion,
        "IsRefundable": isRefundable,
        "CancelPolicies":
        List<dynamic>.from(cancelPolicies.map((x) => x.toJson())),
        "WithTransfers": withTransfers,
        "Name": List<dynamic>.from(name.map((x) => x)),
        "DayRates": List<dynamic>.from(
            dayRates.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
        "TotalFare": totalFare,
        "TotalTax": totalTax,
        "NetAmount": netAmount,
        "NetTax": netTax,
        "MealType": mealType,
        "PriceBreakUp": List<dynamic>.from(priceBreakUp.map((x) => x.toJson())),
        "LastCancellationDeadline": lastCancellationDeadline,
        "Amenities": List<dynamic>.from(amenities.map((x) => x)),
    };
}

class CancelPolicy {
    CancelPolicy({
        required this.fromDate,
        required this.chargeType,
        required this.cancellationCharge,
    });

    String fromDate;
    String chargeType;
    num cancellationCharge;

    factory CancelPolicy.fromJson(Map<String, dynamic> json) => CancelPolicy(
        fromDate: json["FromDate"] ?? "",
        chargeType: json["ChargeType"] ?? "",
        cancellationCharge: json["CancellationCharge"] ?? 0,
    );

    Map<String, dynamic> toJson() => {
        "FromDate": fromDate,
        "ChargeType": chargeType,
        "CancellationCharge": cancellationCharge,
    };
}

class DayRate {
    DayRate({
        required this.basePrice,
    });

    double basePrice;

    factory DayRate.fromJson(Map<String, dynamic> json) => DayRate(
        basePrice: (json["BasePrice"] ?? 0).toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "BasePrice": basePrice,
    };
}

class PriceBreakUp {
    PriceBreakUp({
        required this.roomRate,
        required this.roomTax,
        required this.serviceFee,
        required this.taxBreakup,
    });

    double roomRate;
    double roomTax;
    double serviceFee;
    List<TaxBreakup> taxBreakup;

    factory PriceBreakUp.fromJson(Map<String, dynamic> json) => PriceBreakUp(
        roomRate: (json["RoomRate"] ?? 0).toDouble(),
        roomTax: (json["RoomTax"] ?? 0).toDouble(),
        serviceFee: (json["ServiceFee"] ?? 0).toDouble(),
        taxBreakup: json["TaxBreakup"] == null
            ? []
            : List<TaxBreakup>.from(
            json["TaxBreakup"].map((x) => TaxBreakup.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "RoomRate": roomRate,
        "RoomTax": roomTax,
        "ServiceFee": serviceFee,
        "TaxBreakup": List<dynamic>.from(taxBreakup.map((x) => x.toJson())),
    };
}

class TaxBreakup {
    TaxBreakup({
        required this.taxType,
        required this.taxPercentage,
        required this.taxAmount,
        required this.taxableAmount,
    });

    String taxType;
    int taxPercentage;
    double taxAmount;
    double taxableAmount;

    factory TaxBreakup.fromJson(Map<String, dynamic> json) => TaxBreakup(
        taxType: json["TaxType"] ?? "",
        taxPercentage: json["TaxPercentage"] ?? 0,
        taxAmount: (json["TaxAmount"] ?? 0).toDouble(),
        taxableAmount: (json["TaxableAmount"] ?? 0).toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "TaxType": taxType,
        "TaxPercentage": taxPercentage,
        "TaxAmount": taxAmount,
        "TaxableAmount": taxableAmount,
    };
}

class Status {
    Status({
        required this.code,
        required this.description,
    });

    int code;
    String description;

    factory Status.fromJson(Map<String, dynamic> json) => Status(
        code: json["Code"] ?? 0,
        description: json["Description"] ?? "",
    );

    Map<String, dynamic> toJson() => {
        "Code": code,
        "Description": description,
    };
}

class ValidationInfo {
    ValidationInfo({
        required this.panMandatory,
        required this.passportMandatory,
        required this.corporateBookingAllowed,
        required this.panCountRequired,
        required this.samePaxNameAllowed,
        required this.spaceAllowed,
        required this.specialCharAllowed,
        required this.paxNameMinLength,
        required this.paxNameMaxLength,
        required this.charLimit,
        required this.packageFare,
        required this.packageDetailsMandatory,
        required this.departureDetailsMandatory,
        required this.gstAllowed,
    });

    bool panMandatory;
    bool passportMandatory;
    bool corporateBookingAllowed;
    int panCountRequired;
    bool samePaxNameAllowed;
    bool spaceAllowed;
    bool specialCharAllowed;
    int paxNameMinLength;
    int paxNameMaxLength;
    bool charLimit;
    bool packageFare;
    bool packageDetailsMandatory;
    bool departureDetailsMandatory;
    bool gstAllowed;

    factory ValidationInfo.fromJson(Map<String, dynamic> json) => ValidationInfo(
        panMandatory: json["PanMandatory"] ?? false,
        passportMandatory: json["PassportMandatory"] ?? false,
        corporateBookingAllowed: json["CorporateBookingAllowed"] ?? false,
        panCountRequired: json["PanCountRequired"] ?? 0,
        samePaxNameAllowed: json["SamePaxNameAllowed"] ?? false,
        spaceAllowed: json["SpaceAllowed"] ?? false,
        specialCharAllowed: json["SpecialCharAllowed"] ?? false,
        paxNameMinLength: json["PaxNameMinLength"] ?? 0,
        paxNameMaxLength: json["PaxNameMaxLength"] ?? 0,
        charLimit: json["CharLimit"] ?? false,
        packageFare: json["PackageFare"] ?? false,
        packageDetailsMandatory: json["PackageDetailsMandatory"] ?? false,
        departureDetailsMandatory: json["DepartureDetailsMandatory"] ?? false,
        gstAllowed: json["GSTAllowed"] ?? false,
    );

    Map<String, dynamic> toJson() => {
        "PanMandatory": panMandatory,
        "PassportMandatory": passportMandatory,
        "CorporateBookingAllowed": corporateBookingAllowed,
        "PanCountRequired": panCountRequired,
        "SamePaxNameAllowed": samePaxNameAllowed,
        "SpaceAllowed": spaceAllowed,
        "SpecialCharAllowed": specialCharAllowed,
        "PaxNameMinLength": paxNameMinLength,
        "PaxNameMaxLength": paxNameMaxLength,
        "CharLimit": charLimit,
        "PackageFare": packageFare,
        "PackageDetailsMandatory": packageDetailsMandatory,
        "DepartureDetailsMandatory": departureDetailsMandatory,
        "GSTAllowed": gstAllowed,
    };
}