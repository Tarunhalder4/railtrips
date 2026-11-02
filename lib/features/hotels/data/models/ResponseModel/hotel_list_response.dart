class HotelListResponse {
  Status? status;
  List<HotelListItem>? hotels;

  HotelListResponse({
    this.status,
    this.hotels,
  });

  factory HotelListResponse.fromJson(Map<String, dynamic> json) {
    return HotelListResponse(
      status: json['Status'] != null ? Status.fromJson(json['Status']) : null,
      hotels: json['Hotels'] != null
          ? List<HotelListItem>.from(
              json['Hotels'].map((x) => HotelListItem.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        "Status": status?.toJson(),
        "Hotels": hotels?.map((x) => x.toJson()).toList(),
      };
}

class Status {
  String? code;
  String? description;

  Status({
    this.code,
    this.description,
  });

  factory Status.fromJson(Map<String, dynamic> json) {
    return Status(
      code: json['Code']?.toString(),
      description: json['Description']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        "Code": code,
        "Description": description,
      };
}

class HotelListItem {
  int? hotelCode;
  String? hotelName;
  String? latitude;
  String? longitude;
  String? hotelRating;
  String? address;
  String? countryName;
  String? countryCode;
  String? cityName;
  String? postalCode;
  String? image;

  HotelListItem({
    this.hotelCode,
    this.hotelName,
    this.latitude,
    this.longitude,
    this.hotelRating,
    this.address,
    this.countryName,
    this.countryCode,
    this.cityName,
    this.postalCode,
    this.image,
  });

  factory HotelListItem.fromJson(Map<String, dynamic> json) {
    return HotelListItem(
      hotelCode: json['hotelCode'] is int
          ? json['hotelCode']
          : (json['hotelCode'] != null
              ? int.tryParse(json['hotelCode'].toString())
              : null),
      hotelName: json['hotelName']?.toString(),
      latitude: json['latitude']?.toString(),
      longitude: json['longitude']?.toString(),
      hotelRating: json['hotelRating']?.toString(),
      address: json['address']?.toString(),
      countryName: json['countryName']?.toString(),
      countryCode: json['countryCode']?.toString(),
      cityName: json['cityName']?.toString(),
      postalCode: json['postal_code']?.toString() ?? json['postalCode']?.toString(),
      image: json['image']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        "hotelCode": hotelCode,
        "hotelName": hotelName,
        "latitude": latitude,
        "longitude": longitude,
        "hotelRating": hotelRating,
        "address": address,
        "countryName": countryName,
        "countryCode": countryCode,
        "cityName": cityName,
        "postal_code": postalCode,
        "image": image,
      };
}

