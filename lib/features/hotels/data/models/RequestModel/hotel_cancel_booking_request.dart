class HotelCancelBookingRequest {
  final String agentId;
  final String refNum;
  final String remark;

  HotelCancelBookingRequest({
    required this.agentId,
    required this.refNum,
    required this.remark,
  });

  /// Convert JSON → Model
  factory HotelCancelBookingRequest.fromJson(Map<String, dynamic> json) {
    return HotelCancelBookingRequest(
      agentId: json['agentId'] ?? '',
      refNum: json['ref_num'] ?? '',
      remark: json['remark'] ?? '',
    );
  }

  /// Convert Model → JSON
  Map<String, dynamic> toJson() {
    return {
      "agentId": agentId,
      "ref_num": refNum,
      "remark": remark,
    };
  }
}

