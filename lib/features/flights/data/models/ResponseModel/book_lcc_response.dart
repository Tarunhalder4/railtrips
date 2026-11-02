
import 'package:makeyourtripapp/features/flights/data/models/ResponseModel/pnr_details_model.dart';

class BookLCCResponse {
  final BookingResponseData? response;

  BookLCCResponse({this.response});

  factory BookLCCResponse.fromJson(Map<String, dynamic> json) {
    return BookLCCResponse(
      response: json['Response'] != null
          ? BookingResponseData.fromJson(json['Response'])
          : null,
    );
  }
}


class BookingResponseData {
  final bool? b2b2bStatus;
  final ErrorResponse? error;
  final int? responseStatus;
  final String? traceId;
  final BookingFlightResponse? response;

  BookingResponseData({
    this.b2b2bStatus,
    this.error,
    this.responseStatus,
    this.traceId,
    this.response,
  });

  factory BookingResponseData.fromJson(Map<String, dynamic> json) {
    return BookingResponseData(
      b2b2bStatus: json['B2B2BStatus'],
      error:
      json['Error'] != null ? ErrorResponse.fromJson(json['Error']) : null,
      responseStatus: json['ResponseStatus'],
      traceId: json['TraceId'],
      response: json['Response'] != null
          ? BookingFlightResponse.fromJson(json['Response'])
          : null,
    );
  }
}

class ErrorResponse {
  final int? errorCode;
  final String? errorMessage;

  ErrorResponse({this.errorCode, this.errorMessage});

  factory ErrorResponse.fromJson(Map<String, dynamic> json) {
    return ErrorResponse(
      errorCode: json['ErrorCode'],
      errorMessage: json['ErrorMessage'],
    );
  }
}

class BookingFlightResponse {
  final String? pnr;
  final int? bookingId;
  final bool? ssrDenied;
  final int? status;
  final bool? isPriceChanged;
  final bool? isTimeChanged;
  final FlightItinerary? flightItinerary;

  BookingFlightResponse({
    this.pnr,
    this.bookingId,
    this.ssrDenied,
    this.status,
    this.isPriceChanged,
    this.isTimeChanged,
    this.flightItinerary,
  });

  factory BookingFlightResponse.fromJson(Map<String, dynamic> json) {
    return BookingFlightResponse(
      pnr: json['PNR'],
      bookingId: json['BookingId'],
      ssrDenied: json['SSRDenied'],
      status: json['Status'],
      isPriceChanged: json['IsPriceChanged'],
      isTimeChanged: json['IsTimeChanged'],
      flightItinerary: json['FlightItinerary'] != null
          ? FlightItinerary.fromJson(json['FlightItinerary'])
          : null,
    );
  }
}
