class BookingReportRequest {
  final String agentId;
  final String fromDate;
  final String toDate;
  final String refNum;
  final String txnStatus;
  final String page;
  final String service;

  BookingReportRequest({
    required this.agentId,
    required this.fromDate,
    required this.toDate,
    required this.refNum,
    required this.txnStatus,
    required this.page,
    required this.service,
  });

  factory BookingReportRequest.fromJson(Map<String, dynamic> json) {
    return BookingReportRequest(
      agentId: json['agentId'],
      fromDate: json['fromDate'],
      toDate: json['toDate'],
      refNum: json['ref_num'],
      txnStatus: json['txnStatus'],
      page: json['page'],
      service: json['service'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'agentId': agentId,
      'fromDate': fromDate,
      'toDate': toDate,
      'ref_num': refNum,
      'txnStatus': txnStatus,
      'page': page,
      'service': service,
    };
  }
}
