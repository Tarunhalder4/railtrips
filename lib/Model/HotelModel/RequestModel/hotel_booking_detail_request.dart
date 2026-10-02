class HotelBookingDetailRequest {
  final String agentId;
  final String refNum;

  HotelBookingDetailRequest({
    required this.agentId,
    required this.refNum,
  });

  /// Convert JSON → Model
  factory HotelBookingDetailRequest.fromJson(Map<String, dynamic> json) {
    return HotelBookingDetailRequest(
      agentId: json['agentId'] ?? '',
      refNum: json['ref_num'] ?? '',
    );
  }

  /// Convert Model → JSON
  Map<String, dynamic> toJson() {
    return {
      "agentId": agentId,
      "ref_num": refNum,
    };
  }
}
