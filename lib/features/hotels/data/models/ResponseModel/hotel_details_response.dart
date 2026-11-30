class HotelDetailResponse {
  Status? status;
  List<HotelDetails>? hotelDetails;

  HotelDetailResponse({this.status, this.hotelDetails});

  factory HotelDetailResponse.fromJson(Map<String, dynamic> json) {
    return HotelDetailResponse(
      status: json['status'] != null ? Status.fromJson(json['status']) : null,
      hotelDetails: json['hotelDetails'] != null
          ? List<HotelDetails>.from(
              json['hotelDetails'].map((x) => HotelDetails.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        "status": status?.toJson(),
        "hotelDetails": hotelDetails?.map((x) => x.toJson()).toList(),
      };
}

class Status {
  int? statusCode;
  String? statusDesc;

  Status({this.statusCode, this.statusDesc});

  factory Status.fromJson(Map<String, dynamic> json) {
    return Status(
      statusCode: json['code'] ?? json['StatusCode'],
      statusDesc: json['description'] ?? json['StatusDesc'],
    );
  }

  Map<String, dynamic> toJson() => {
        "code": statusCode,
        "description": statusDesc,
      };
}

class HotelDetails {
  String? hotelCode;
  String? hotelName;
  String? description;
  List<String>? hotelFacilities;
  Map<String, dynamic>? attractions;
  List<String>? images;
  String? address;
  String? pinCode;
  String? cityId;
  String? countryName;
  String? phoneNumber;
  String? email;
  String? hotelWebsiteUrl;
  String? faxNumber;
  String? map;
  int? hotelRating;
  String? cityName;
  String? countryCode;
  String? checkInTime;
  String? checkOutTime;
  HotelFees? hotelFees;

  // Parsed from Map field
  double? latitude;
  double? longitude;

  HotelDetails({
    this.hotelCode,
    this.hotelName,
    this.description,
    this.hotelFacilities,
    this.attractions,
    this.images,
    this.address,
    this.pinCode,
    this.cityId,
    this.countryName,
    this.phoneNumber,
    this.email,
    this.hotelWebsiteUrl,
    this.faxNumber,
    this.map,
    this.hotelRating,
    this.cityName,
    this.countryCode,
    this.checkInTime,
    this.checkOutTime,
    this.hotelFees,
    this.latitude,
    this.longitude,
  });

  factory HotelDetails.fromJson(Map<String, dynamic> json) {
    // Parse Map field to extract latitude and longitude
    double? lat;
    double? lng;
    if (json['Map'] != null && json['Map'].toString().contains('|')) {
      List<String> mapParts = json['Map'].toString().split('|');
      if (mapParts.length >= 2) {
        lat = double.tryParse(mapParts[0].trim());
        lng = double.tryParse(mapParts[1].trim());
      }
    }

    return HotelDetails(
      hotelCode: json['hotelCode'],
      hotelName: json['hotelName'],
      description: json['description'],
      hotelFacilities: json['hotelFacilities'] != null
          ? List<String>.from(json['hotelFacilities'])
          : null,
      attractions: json['attractions'] != null
          ? Map<String, dynamic>.from(json['attractions'])
          : null,
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      address: json['address'],
      pinCode: json['pinCode'],
      cityId: json['cityId'],
      countryName: json['countryName'],
      phoneNumber: json['phoneNumber'],
      email: json['email'],
      hotelWebsiteUrl: json['hotelWebsiteUrl'],
      faxNumber: json['faxNumber'],
      map: json['map'],
      hotelRating: json['hotelRating'] is int
          ? json['hotelRating'] as int
          : (json['hotelRating'] != null
              ? int.tryParse(json['hotelRating'].toString())
              : null),
      cityName: json['cityName'],
      countryCode: json['countryCode'],
      checkInTime: json['checkInTime'],
      checkOutTime: json['checkOutTime'],
      hotelFees: json['hotelFees'] != null
          ? HotelFees.fromJson(json['hotelFees'])
          : null,
      latitude: lat,
      longitude: lng,
    );
  }

  Map<String, dynamic> toJson() => {
        "hotelCode": hotelCode,
        "hotelName": hotelName,
        "description": description,
        "hotelFacilities": hotelFacilities,
        "attractions": attractions,
        "images": images,
        "address": address,
        "pinCode": pinCode,
        "cityId": cityId,
        "countryName": countryName,
        "phoneNumber": phoneNumber,
        "email": email,
        "hotelWebsiteUrl": hotelWebsiteUrl,
        "faxNumber": faxNumber,
        "map": map,
        "hotelRating": hotelRating,
        "cityName": cityName,
        "countryCode": countryCode,
        "checkInTime": checkInTime,
        "checkOutTime": checkOutTime,
        "hotelFees": hotelFees?.toJson(),
      };
}

class HotelFees {
  String? hotelId;
  List<dynamic>? optional;
  List<dynamic>? mandatory;

  HotelFees({
    this.hotelId,
    this.optional,
    this.mandatory,
  });

  factory HotelFees.fromJson(Map<String, dynamic> json) {
    return HotelFees(
      hotelId: json['hotelId'],
      optional: json['optional'] != null
          ? List<dynamic>.from(json['optional'])
          : null,
      mandatory: json['mandatory'] != null
          ? List<dynamic>.from(json['mandatory'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        "hotelId": hotelId,
        "optional": optional,
        "mandatory": mandatory,
      };
}
