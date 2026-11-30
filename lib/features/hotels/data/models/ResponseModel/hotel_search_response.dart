class HotelSearchResponse {
  Status? status;
  List<HotelResult>? hotelResult;
  double? appCharge;

  HotelSearchResponse({
    this.status,
    this.hotelResult,
    this.appCharge,
  });

  factory HotelSearchResponse.fromJson(Map<String, dynamic> json) {
    print("tarun data aa rha hai 1 ");
    return HotelSearchResponse(
      status: json['Status'] != null ? Status.fromJson(json['Status']) : null,
      hotelResult: json['HotelResult'] != null
          ? List<HotelResult>.from(
              json['HotelResult'].map((x) => HotelResult.fromJson(x)))
          : null,
      appCharge: json['APPCharge'] is num
          ? (json['APPCharge'] as num).toDouble()
          : (json['APPCharge'] != null
              ? double.tryParse(json['APPCharge'].toString())
              : null),
    );
  }

  Map<String, dynamic> toJson() => {
        "Status": status?.toJson(),
        "HotelResult": hotelResult?.map((x) => x.toJson()).toList(),
        "APPCharge": appCharge,
      };
}

class Status {
  int? code;
  String? description;

  Status({
    this.code,
    this.description,
  });

  factory Status.fromJson(Map<String, dynamic> json) {
    return Status(
      code: json['Code'] is int
          ? json['Code']
          : (json['Code'] != null
              ? int.tryParse(json['Code'].toString())
              : null),
      description: json['Description']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        "Code": code,
        "Description": description,
      };


}

class HotelResult {
  HotelResult({
    required this.hotelCode,
    required this.currency,
    required this.rooms,
  });

  String hotelCode;
  Currency currency;
  List<Room> rooms;

  factory HotelResult.fromJson(Map<dynamic, dynamic> json) => HotelResult(
    hotelCode: json["HotelCode"]?.toString() ?? "",
    currency:
    currencyValues.map[json["Currency"]?.toString()] ?? Currency.INR,
    rooms:
    List<Room>.from(json["Rooms"]?.map((x) => Room.fromJson(x)) ?? []),
  );

  Map<dynamic, dynamic> toJson() => {
    "HotelCode": hotelCode,
    "Currency": currencyValues.reverse[currency],
    "Rooms": List<dynamic>.from(rooms.map((x) => x.toJson())),
  };
}

enum Currency { INR }

final currencyValues = EnumValues({"INR": Currency.INR});

class Room {
  Room({
    required this.bookingCode,
    required this.totalFare,
    required this.mealType,
    required this.inclusion,
    required this.isRefundable,
    this.roomPromotion,
    required this.totalTax,
    required this.cancelPolicies,
    required this.withTransfers,
    required this.name,
    required this.dayRates,
    this.beddingGroup,
  });

  String bookingCode;
  double totalFare;
  MealType mealType;
  String inclusion;
  bool isRefundable;
  List<String>? roomPromotion;
  double totalTax;
  List<CancelPolicy> cancelPolicies;
  bool withTransfers;
  List<String> name;
  List<List<DayRate>> dayRates;
  String? beddingGroup;

  factory Room.fromJson(Map<dynamic, dynamic> json) => Room(
    bookingCode: json["BookingCode"]?.toString() ?? "",
    totalFare: (json["TotalFare"] is num)
        ? json["TotalFare"].toDouble()
        : (json["TotalFare"] is String
        ? double.tryParse(json["TotalFare"]) ?? 0.0
        : 0.0),
    mealType: mealTypeValues.map[json["MealType"]?.toString()] ??
        MealType.ROOM_ONLY,
    inclusion: json["Inclusion"]?.toString() ?? "",
    isRefundable: json["IsRefundable"] ?? false,
    roomPromotion: json["RoomPromotion"] == null
        ? []
        : List<String>.from(
        json["RoomPromotion"]!.map((x) => x.toString())),
    totalTax: (json["TotalTax"] is num)
        ? json["TotalTax"].toDouble()
        : (json["TotalTax"] is String
        ? double.tryParse(json["TotalTax"]) ?? 0.0
        : 0.0),
    cancelPolicies: List<CancelPolicy>.from(
        (json["CancelPolicies"] as List<dynamic>?)
            ?.map((x) => CancelPolicy.fromJson(x)) ??
            []),
    withTransfers: json["WithTransfers"] ?? false,
    name: List<String>.from(
        (json["Name"] as List<dynamic>?)?.map((x) => x.toString()) ?? []),
    dayRates: List<List<DayRate>>.from((json["DayRates"] as List<dynamic>?)
        ?.map((x) => List<DayRate>.from((x as List<dynamic>)
        .map((dayRate) => DayRate.fromJson(dayRate)))) ??
        []),
    beddingGroup: json["BeddingGroup"]?.toString(),
  );

  Map<dynamic, dynamic> toJson() => {
    "BookingCode": bookingCode,
    "TotalFare": totalFare,
    "MealType": mealTypeValues.reverse[mealType],
    "Inclusion": inclusion,
    "IsRefundable": isRefundable,
    "RoomPromotion": roomPromotion == null
        ? []
        : List<dynamic>.from(roomPromotion!.map((x) => x)),
    "TotalTax": totalTax,
    "CancelPolicies":
    List<dynamic>.from(cancelPolicies.map((x) => x.toJson())),
    "WithTransfers": withTransfers,
    "Name": List<dynamic>.from(name.map((x) => x)),
    "DayRates": List<dynamic>.from(
        dayRates.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
    "BeddingGroup": beddingGroup,
  };
}

class CancelPolicy {
  CancelPolicy({
    required this.chargeType,
    required this.fromDate,
    required this.cancellationCharge,
  });

  ChargeType chargeType;
  String fromDate;
  int cancellationCharge;

  factory CancelPolicy.fromJson(Map<dynamic, dynamic> json) => CancelPolicy(
    chargeType: chargeTypeValues.map[json["ChargeType"]?.toString()] ??
        ChargeType.PERCENTAGE,
    fromDate: json["FromDate"]?.toString() ?? "",
    cancellationCharge: (json["CancellationCharge"] is int)
        ? json["CancellationCharge"]
        : (json["CancellationCharge"] is num
        ? (json["CancellationCharge"] as num).toInt()
        : 0),
  );

  Map<dynamic, dynamic> toJson() => {
    "ChargeType": chargeTypeValues.reverse[chargeType],
    "FromDate": fromDate,
    "CancellationCharge": cancellationCharge,
  };
}

enum ChargeType { PERCENTAGE }

final chargeTypeValues = EnumValues({"Percentage": ChargeType.PERCENTAGE});

enum FromDate { THE_27102025000000 }

final fromDateValues =
EnumValues({"27-10-2025 00:00:00": FromDate.THE_27102025000000});

class DayRate {
  DayRate({
    required this.basePrice,
  });

  double basePrice;

  factory DayRate.fromJson(Map<dynamic, dynamic> json) => DayRate(
    basePrice: (json["BasePrice"] is num)
        ? json["BasePrice"].toDouble()
        : (json["BasePrice"] is String
        ? double.tryParse(json["BasePrice"]) ?? 0.0
        : 0.0),
  );

  Map<dynamic, dynamic> toJson() => {
    "BasePrice": basePrice,
  };
}

enum MealType { ROOM_ONLY, BREAKFAST_FOR_2, BREAK_FAST, DINNER }

final mealTypeValues = EnumValues({
  "Breakfast_For_2": MealType.BREAKFAST_FOR_2,
  "BreakFast": MealType.BREAK_FAST,
  "Dinner": MealType.DINNER,
  "Room_Only": MealType.ROOM_ONLY
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}


// class Status {
//   Status({
//     required this.description,
//     required this.code,
//   });
//
//   String description;
//   int code;
//
//   factory Status.fromJson(Map<dynamic, dynamic> json) => Status(
//     description: json["Description"]?.toString() ?? "",
//     code: (json["Code"] is int)
//         ? json["Code"]
//         : (json["Code"] is num ? (json["Code"] as num).toInt() : 0),
//   );
//
//   Map<dynamic, dynamic> toJson() => {
//     "Description": description,
//     "Code": code,
//   };
// }







// class HotelSearch1Response {
//   Status? status;
//   List<HotelDetails>? hotelDetails;
//
//   HotelSearch1Response({this.status, this.hotelDetails});
//
//   HotelSearch1Response.fromJson(Map<String, dynamic> json) {
//     status =
//     json['status'] != null ? new Status.fromJson(json['status']) : null;
//     if (json['hotelDetails'] != null) {
//       hotelDetails = <HotelDetails>[];
//       json['hotelDetails'].forEach((v) {
//         hotelDetails!.add(new HotelDetails.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.status != null) {
//       data['status'] = this.status!.toJson();
//     }
//     if (this.hotelDetails != null) {
//       data['hotelDetails'] = this.hotelDetails!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class Status {
//   int? code;
//   String? description;
//
//   Status({this.code, this.description});
//
//   Status.fromJson(Map<String, dynamic> json) {
//     code = json['code'];
//     description = json['description'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['code'] = this.code;
//     data['description'] = this.description;
//     return data;
//   }
// }
//
// class HotelDetails {
//   String? hotelCode;
//   String? hotelName;
//   String? description;
//   String? address;
//   String? pinCode;
//   String? cityId;
//   String? cityName;
//   String? countryName;
//   String? countryCode;
//   String? phoneNumber;
//   String? email;
//   String? hotelWebsiteUrl;
//   String? faxNumber;
//   String? map;
//   int? hotelRating;
//   String? checkInTime;
//   String? checkOutTime;
//   String? image;
//   List<String>? images;
//   List<String>? hotelFacilities;
//   Null? roomDetails;
//
//   HotelDetails(
//       {this.hotelCode,
//         this.hotelName,
//         this.description,
//         this.address,
//         this.pinCode,
//         this.cityId,
//         this.cityName,
//         this.countryName,
//         this.countryCode,
//         this.phoneNumber,
//         this.email,
//         this.hotelWebsiteUrl,
//         this.faxNumber,
//         this.map,
//         this.hotelRating,
//         this.checkInTime,
//         this.checkOutTime,
//         this.image,
//         this.images,
//         this.hotelFacilities,
//         this.roomDetails});
//
//   HotelDetails.fromJson(Map<String, dynamic> json) {
//     hotelCode = json['hotelCode'];
//     hotelName = json['hotelName'];
//     description = json['description'];
//     address = json['address'];
//     pinCode = json['pinCode'];
//     cityId = json['cityId'];
//     cityName = json['cityName'];
//     countryName = json['countryName'];
//     countryCode = json['countryCode'];
//     phoneNumber = json['phoneNumber'];
//     email = json['email'];
//     hotelWebsiteUrl = json['hotelWebsiteUrl'];
//     faxNumber = json['faxNumber'];
//     map = json['map'];
//     hotelRating = json['hotelRating'];
//     checkInTime = json['checkInTime'];
//     checkOutTime = json['checkOutTime'];
//     image = json['image'];
//     images = json['images'].cast<String>();
//     hotelFacilities = json['hotelFacilities'].cast<String>();
//     roomDetails = json['roomDetails'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['hotelCode'] = this.hotelCode;
//     data['hotelName'] = this.hotelName;
//     data['description'] = this.description;
//     data['address'] = this.address;
//     data['pinCode'] = this.pinCode;
//     data['cityId'] = this.cityId;
//     data['cityName'] = this.cityName;
//     data['countryName'] = this.countryName;
//     data['countryCode'] = this.countryCode;
//     data['phoneNumber'] = this.phoneNumber;
//     data['email'] = this.email;
//     data['hotelWebsiteUrl'] = this.hotelWebsiteUrl;
//     data['faxNumber'] = this.faxNumber;
//     data['map'] = this.map;
//     data['hotelRating'] = this.hotelRating;
//     data['checkInTime'] = this.checkInTime;
//     data['checkOutTime'] = this.checkOutTime;
//     data['image'] = this.image;
//     data['images'] = this.images;
//     data['hotelFacilities'] = this.hotelFacilities;
//     data['roomDetails'] = this.roomDetails;
//     return data;
//   }
// }

