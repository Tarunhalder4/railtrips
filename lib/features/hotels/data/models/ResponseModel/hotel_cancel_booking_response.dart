class HotelCancelBookingResponse {
  final String? changeRequestStatus;
  final String? cancellationId;
  final Status? status;

  HotelCancelBookingResponse({
    this.changeRequestStatus,
    this.cancellationId,
    this.status,
  });

  factory HotelCancelBookingResponse.fromJson(Map<String, dynamic> json) {
    return HotelCancelBookingResponse(
      changeRequestStatus: json['ChangeRequestStatus']?.toString(),
      cancellationId: json['CancellationId']?.toString(),
      status: json['Status'] != null ? Status.fromJson(json['Status']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "ChangeRequestStatus": changeRequestStatus,
      "CancellationId": cancellationId,
      "Status": status?.toJson(),
    };
  }
}

class Status {
  final String? code;
  final String? description;

  Status({
    this.code,
    this.description,
  });

  factory Status.fromJson(Map<String, dynamic> json) {
    return Status(
      code: json['Code']?.toString(),
      description: json['Description']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "Code": code,
      "Description": description,
    };
  }
}

