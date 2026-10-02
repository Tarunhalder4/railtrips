class HotelDetailsByCodesRequest {
  final String hotelCodes;

  HotelDetailsByCodesRequest({
    required this.hotelCodes,
  });

  factory HotelDetailsByCodesRequest.fromJson(Map<String, dynamic> json) {
    return HotelDetailsByCodesRequest(
      hotelCodes: json['hotelCodes'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hotelCodes': hotelCodes,
    };
  }
}

