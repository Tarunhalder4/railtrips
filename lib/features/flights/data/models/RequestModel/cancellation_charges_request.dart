class CancellationChargesRequest {
  final String refNum;
  final String requestType; // FullCancellation = 1, PartialCancellation = 2, Reissuance = 3
  final String responseType; //success = 1, error  = 2, hit live = 3

  CancellationChargesRequest({
    required this.refNum,
    required this.requestType,
    required this.responseType
  });

  factory CancellationChargesRequest.fromJson(Map<String, dynamic> json) {
    return CancellationChargesRequest(
      refNum: json['ref_num'],
      requestType: json['requestType'],
      responseType: json['responseType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ref_num': refNum,
      'requestType': requestType,
      'responseType': responseType,
    };
  }
}
