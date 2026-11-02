class CancellationChargesModel {
  final Response response;

  CancellationChargesModel({required this.response});

  factory CancellationChargesModel.fromJson(Map<String, dynamic> json) {
    return CancellationChargesModel(
      response: Response.fromJson(json['Response']),
    );
  }
}

class Response {
  final int responseStatus;
  final String traceId;
  final int refundAmount;
  final int cancellationCharge;
  final String currency;
  final GST gst;
  final dynamic cancelChargeDetails;

  Response({
    required this.responseStatus,
    required this.traceId,
    required this.refundAmount,
    required this.cancellationCharge,
    required this.currency,
    required this.gst,
    this.cancelChargeDetails,
  });

  factory Response.fromJson(Map<String, dynamic> json) {
    return Response(
      responseStatus: json['ResponseStatus'] ?? 0,
      traceId: json['TraceId'] ?? '',
      refundAmount: json['RefundAmount'] ?? 0,
      cancellationCharge: json['CancellationCharge'] ?? 0,
      currency: json['Currency'] ?? 'INR',
      gst: GST.fromJson(json['GST'] ?? {}),
      cancelChargeDetails: json['CancelChargeDetails'],
    );
  }
}

class GST {
  final int cgstAmount;
  final int cgstRate;
  final int cessAmount;
  final int cessRate;
  final int igstAmount;
  final int igstRate;
  final int sgstAmount;
  final int sgstRate;
  final int taxableAmount;

  GST({
    required this.cgstAmount,
    required this.cgstRate,
    required this.cessAmount,
    required this.cessRate,
    required this.igstAmount,
    required this.igstRate,
    required this.sgstAmount,
    required this.sgstRate,
    required this.taxableAmount,
  });

  factory GST.fromJson(Map<String, dynamic> json) {
    return GST(
      cgstAmount: json['CGSTAmount'] ?? 0,
      cgstRate: json['CGSTRate'] ?? 0,
      cessAmount: json['CessAmount'] ?? 0,
      cessRate: json['CessRate'] ?? 0,
      igstAmount: json['IGSTAmount'] ?? 0,
      igstRate: json['IGSTRate'] ?? 0,
      sgstAmount: json['SGSTAmount'] ?? 0,
      sgstRate: json['SGSTRate'] ?? 0,
      taxableAmount: json['TaxableAmount'] ?? 0,
    );
  }
}
