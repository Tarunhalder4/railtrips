import 'hotel_search_request_model.dart';

class HotelSearch1Request {
  final String agentId;
  final String checkIn;
  final String checkOut;
  final String hotelCodes;
  final int noOfRooms;
  final int page;
  final List<PaxRoom> paxRooms;
  final String? guestNationality;
  final dynamic filters;

  HotelSearch1Request({
    required this.agentId,
    required this.checkIn,
    required this.checkOut,
    required this.hotelCodes,
    required this.noOfRooms,
    required this.page,
    required this.paxRooms,
    this.filters,
    required this.guestNationality,
  });

  factory HotelSearch1Request.fromJson(Map<String, dynamic> json) {
    return HotelSearch1Request(
      agentId: json['agentId'] ?? '',
      checkIn: json['checkIn'] ?? '',
      checkOut: json['checkOut'] ?? '',
      hotelCodes: json['hotelCodes'] ?? '',
      noOfRooms: json['noOfRooms'] ?? 0,
      page: json['page'] ?? 0,
      paxRooms: (json['paxRooms'] as List<dynamic>?)
          ?.map((x) => PaxRoom.fromJson(x))
          .toList() ??
          [],
      filters: json['filters'],
      guestNationality: json['guestNationality'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'agentId': agentId,
      'checkIn': checkIn,
      'checkOut': checkOut,
      'hotelCodes': hotelCodes,
      'noOfRooms': noOfRooms,
      'page': page,
      'paxRooms': paxRooms.map((x) => x.toJson()).toList(),
      'filters': filters,
      'guestNationality': guestNationality,
    };
  }
}

