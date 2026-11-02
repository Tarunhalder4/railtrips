class CancelTicketRequest {
  final String agentId;
  final String refNum;
  final String requestType; // NotSet = 0, FullCancellation = 1, PartialCancellation = 2, Reissuance = 3
  final String cancellationType;
  final String responseType;
  final String remark;

  CancelTicketRequest({
    required this.agentId,
    required this.refNum,
    required this.requestType,
    required this.cancellationType,
    required this.responseType,
    required this.remark,
  });

  factory CancelTicketRequest.fromJson(Map<String, dynamic> json) {
    return CancelTicketRequest(
      agentId: json['agentId'],
      refNum: json['ref_num'],
      requestType: json['requestType'],
      cancellationType: json['cancellationType'],
      responseType: json['responseType'],
      remark: json['remark'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'agentId': agentId,
      'ref_num': refNum,
      'requestType': requestType,
      'cancellationType': cancellationType,
      'responseType': responseType,
      'remark': remark,
    };
  }
}
