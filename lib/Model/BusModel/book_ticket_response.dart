class BookTicketResponse {
  final BookResult? bookResult;

  BookTicketResponse({this.bookResult});

  factory BookTicketResponse.fromJson(Map<String, dynamic> json) {
    return BookTicketResponse(
      bookResult: json['BookResult'] != null
          ? BookResult.fromJson(json['BookResult'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'BookResult': bookResult?.toJson(),
    };
  }
}

class BookResult {
  final int? responseStatus;
  final ErrorData? error;
  final String? traceId;
  final String? busBookingStatus;
  final double? invoiceAmount;
  final String? invoiceNumber;
  final int? busId;
  final String? ticketNo;
  final String? travelOperatorPNR;

  BookResult({
    this.responseStatus,
    this.error,
    this.traceId,
    this.busBookingStatus,
    this.invoiceAmount,
    this.invoiceNumber,
    this.busId,
    this.ticketNo,
    this.travelOperatorPNR,
  });

  factory BookResult.fromJson(Map<String, dynamic> json) {
    return BookResult(
      responseStatus: json['ResponseStatus'],
      error: json['Error'] != null ? ErrorData.fromJson(json['Error']) : null,
      traceId: json['TraceId'],
      busBookingStatus: json['BusBookingStatus'],
      invoiceAmount: (json['InvoiceAmount'] != null)
          ? json['InvoiceAmount'].toDouble()
          : null,
      invoiceNumber: json['InvoiceNumber'],
      busId: json['BusId'],
      ticketNo: json['TicketNo'],
      travelOperatorPNR: json['TravelOperatorPNR'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ResponseStatus': responseStatus,
      'Error': error?.toJson(),
      'TraceId': traceId,
      'BusBookingStatus': busBookingStatus,
      'InvoiceAmount': invoiceAmount,
      'InvoiceNumber': invoiceNumber,
      'BusId': busId,
      'TicketNo': ticketNo,
      'TravelOperatorPNR': travelOperatorPNR,
    };
  }
}

class ErrorData {
  final int? errorCode;
  final String? errorMessage;

  ErrorData({this.errorCode, this.errorMessage});

  factory ErrorData.fromJson(Map<String, dynamic> json) {
    return ErrorData(
      errorCode: json['ErrorCode'],
      errorMessage: json['ErrorMessage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ErrorCode': errorCode,
      'ErrorMessage': errorMessage,
    };
  }
}
