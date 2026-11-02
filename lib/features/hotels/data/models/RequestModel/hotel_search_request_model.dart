class HotelSearchRequest {
  final String agentId;
  final String checkIn;
  final String checkOut;
  final String cityCode;
  final int noOfRooms;
  final int page;
  final List<PaxRoom> paxRooms;
  final String? guestNationality;
  final dynamic filters;

  HotelSearchRequest({
    required this.agentId,
    required this.checkIn,
    required this.checkOut,
    required this.cityCode,
    required this.noOfRooms,
    required this.page,
    required this.paxRooms,
    this.filters,
    required this.guestNationality,
  });

  factory HotelSearchRequest.fromJson(Map<String, dynamic> json) {
    return HotelSearchRequest(
      agentId: json['agentId'] ?? '',
      checkIn: json['checkIn'] ?? '',
      checkOut: json['checkOut'] ?? '',
      cityCode: json['cityCode'] ?? '',
      noOfRooms: json['noOfRooms'] ?? 0,
      page: json['page'] ?? 1,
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
      'cityCode': cityCode,
      'noOfRooms': noOfRooms,
      'page': page,
      'paxRooms': paxRooms.map((x) => x.toJson()).toList(),
      'filters': filters,
      'guestNationality': guestNationality,
    };
  }
}

class PaxRoom {
  final int adults;
  final int children;
  final List<int> childrenAges;

  PaxRoom({
    required this.adults,
    required this.children,
    required this.childrenAges,
  });

  factory PaxRoom.fromJson(Map<String, dynamic> json) {
    return PaxRoom(
      adults: json['adults'] ?? 0,
      children: json['children'] ?? 0,
      childrenAges: (json['childrenAges'] as List<dynamic>?)
          ?.map((age) => age as int)
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'adults': adults,
      'children': children,
      'childrenAges': childrenAges,
    };
  }
}

