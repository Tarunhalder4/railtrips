class HotelBookingDetailResponse {
  final GetBookingDetailResult? getBookingDetailResult;
  final String? bookingStatus;
  final String? debitAmount;
  final String? commission;

  HotelBookingDetailResponse({
    this.getBookingDetailResult,
    this.bookingStatus,
    this.debitAmount,
    this.commission,
  });

  factory HotelBookingDetailResponse.fromJson(Map<String, dynamic> json) {
    return HotelBookingDetailResponse(
      getBookingDetailResult: json['GetBookingDetailResult'] != null
          ? GetBookingDetailResult.fromJson(json['GetBookingDetailResult'])
          : null,
      bookingStatus: json['BookingStatus'],
      debitAmount: json['DebitAmount'],
      commission: json['Commission'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'GetBookingDetailResult': getBookingDetailResult?.toJson(),
      'BookingStatus': bookingStatus,
      'DebitAmount': debitAmount,
      'Commission': commission,
    };
  }
}

class GetBookingDetailResult {
  final String? tboReferenceNo;
  final bool? voucherStatus;
  final int? responseStatus;
  final ErrorDetail? error;
  final String? traceId;
  final int? status;
  final String? hotelBookingStatus;
  final String? confirmationNo;
  final String? bookingRefNo;
  final int? bookingId;
  final bool? isPriceChanged;
  final bool? isCancellationPolicyChanged;
  final List<RoomDetail>? rooms;
  final double? netAmount;
  final double? netTax;
  final List<String>? rateConditions;
  final String? agentRemarks;
  final String? bookingSource;
  final String? creditNoteGSTIN;
  final String? gstin;
  final String? guestNationality;
  final HotelItineraryTracking? hotelItineraryTracking;
  final dynamic hotelPolicyDetail;
  final dynamic intHotelPassportDetails;
  final double? invoiceAmount;
  final String? invoiceCreatedOn;
  final String? invoiceNo;
  final bool? isCorporate;
  final String? lastCancellationDeadline;
  final String? hotelConfirmationNo;
  final String? hotelCode;
  final int? hotelId;
  final String? hotelName;
  final String? tboHotelCode;
  final int? starRating;
  final String? addressLine1;
  final String? addressLine2;
  final String? countryCode;
  final String? latitude;
  final String? longitude;
  final String? city;
  final int? cityId;
  final String? checkInDate;
  final String? initialCheckInDate;
  final String? checkOutDate;
  final String? initialCheckOutDate;
  final String? lastCancellationDate;
  final String? lastVoucherDate;
  final int? noOfRooms;
  final String? bookingDate;
  final String? specialRequest;
  final bool? isDomestic;
  final bool? bookingAllowedForRoamer;

  GetBookingDetailResult({
    this.tboReferenceNo,
    this.voucherStatus,
    this.responseStatus,
    this.error,
    this.traceId,
    this.status,
    this.hotelBookingStatus,
    this.confirmationNo,
    this.bookingRefNo,
    this.bookingId,
    this.isPriceChanged,
    this.isCancellationPolicyChanged,
    this.rooms,
    this.netAmount,
    this.netTax,
    this.rateConditions,
    this.agentRemarks,
    this.bookingSource,
    this.creditNoteGSTIN,
    this.gstin,
    this.guestNationality,
    this.hotelItineraryTracking,
    this.hotelPolicyDetail,
    this.intHotelPassportDetails,
    this.invoiceAmount,
    this.invoiceCreatedOn,
    this.invoiceNo,
    this.isCorporate,
    this.lastCancellationDeadline,
    this.hotelConfirmationNo,
    this.hotelCode,
    this.hotelId,
    this.hotelName,
    this.tboHotelCode,
    this.starRating,
    this.addressLine1,
    this.addressLine2,
    this.countryCode,
    this.latitude,
    this.longitude,
    this.city,
    this.cityId,
    this.checkInDate,
    this.initialCheckInDate,
    this.checkOutDate,
    this.initialCheckOutDate,
    this.lastCancellationDate,
    this.lastVoucherDate,
    this.noOfRooms,
    this.bookingDate,
    this.specialRequest,
    this.isDomestic,
    this.bookingAllowedForRoamer,
  });

  factory GetBookingDetailResult.fromJson(Map<String, dynamic> json) {
    return GetBookingDetailResult(
      tboReferenceNo: json['TBOReferenceNo'],
      voucherStatus: json['VoucherStatus'],
      responseStatus: json['ResponseStatus'],
      error: json['Error'] != null ? ErrorDetail.fromJson(json['Error']) : null,
      traceId: json['TraceId'],
      status: json['Status'],
      hotelBookingStatus: json['HotelBookingStatus'],
      confirmationNo: json['ConfirmationNo'],
      bookingRefNo: json['BookingRefNo'],
      bookingId: json['BookingId'],
      isPriceChanged: json['IsPriceChanged'],
      isCancellationPolicyChanged: json['IsCancellationPolicyChanged'],
      rooms: json['Rooms'] != null
          ? (json['Rooms'] as List).map((x) => RoomDetail.fromJson(x)).toList()
          : null,
      netAmount: json['NetAmount']?.toDouble(),
      netTax: json['NetTax']?.toDouble(),
      rateConditions: json['RateConditions'] != null
          ? List<String>.from(json['RateConditions'])
          : null,
      agentRemarks: json['AgentRemarks'],
      bookingSource: json['BookingSource'],
      creditNoteGSTIN: json['CreditNoteGSTIN'],
      gstin: json['GSTIN'],
      guestNationality: json['GuestNationality'],
      hotelItineraryTracking: json['HotelItineraryTracking'] != null
          ? HotelItineraryTracking.fromJson(json['HotelItineraryTracking'])
          : null,
      hotelPolicyDetail: json['HotelPolicyDetail'],
      intHotelPassportDetails: json['IntHotelPassportDetails'],
      invoiceAmount: json['InvoiceAmount']?.toDouble(),
      invoiceCreatedOn: json['InvoiceCreatedOn'],
      invoiceNo: json['InvoiceNo'],
      isCorporate: json['IsCorporate'],
      lastCancellationDeadline: json['LastCancellationDeadline'],
      hotelConfirmationNo: json['HotelConfirmationNo'],
      hotelCode: json['HotelCode'],
      hotelId: json['HotelId'],
      hotelName: json['HotelName'],
      tboHotelCode: json['TBOHotelCode'],
      starRating: json['StarRating'],
      addressLine1: json['AddressLine1'],
      addressLine2: json['AddressLine2'],
      countryCode: json['CountryCode'],
      latitude: json['Latitude'],
      longitude: json['Longitude'],
      city: json['City'],
      cityId: json['CityId'],
      checkInDate: json['CheckInDate'],
      initialCheckInDate: json['InitialCheckInDate'],
      checkOutDate: json['CheckOutDate'],
      initialCheckOutDate: json['InitialCheckOutDate'],
      lastCancellationDate: json['LastCancellationDate'],
      lastVoucherDate: json['LastVoucherDate'],
      noOfRooms: json['NoOfRooms'],
      bookingDate: json['BookingDate'],
      specialRequest: json['SpecialRequest'],
      isDomestic: json['IsDomestic'],
      bookingAllowedForRoamer: json['BookingAllowedForRoamer'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'TBOReferenceNo': tboReferenceNo,
      'VoucherStatus': voucherStatus,
      'ResponseStatus': responseStatus,
      'Error': error?.toJson(),
      'TraceId': traceId,
      'Status': status,
      'HotelBookingStatus': hotelBookingStatus,
      'ConfirmationNo': confirmationNo,
      'BookingRefNo': bookingRefNo,
      'BookingId': bookingId,
      'IsPriceChanged': isPriceChanged,
      'IsCancellationPolicyChanged': isCancellationPolicyChanged,
      'Rooms': rooms?.map((x) => x.toJson()).toList(),
      'NetAmount': netAmount,
      'NetTax': netTax,
      'RateConditions': rateConditions,
      'AgentRemarks': agentRemarks,
      'BookingSource': bookingSource,
      'CreditNoteGSTIN': creditNoteGSTIN,
      'GSTIN': gstin,
      'GuestNationality': guestNationality,
      'HotelItineraryTracking': hotelItineraryTracking?.toJson(),
      'HotelPolicyDetail': hotelPolicyDetail,
      'IntHotelPassportDetails': intHotelPassportDetails,
      'InvoiceAmount': invoiceAmount,
      'InvoiceCreatedOn': invoiceCreatedOn,
      'InvoiceNo': invoiceNo,
      'IsCorporate': isCorporate,
      'LastCancellationDeadline': lastCancellationDeadline,
      'HotelConfirmationNo': hotelConfirmationNo,
      'HotelCode': hotelCode,
      'HotelId': hotelId,
      'HotelName': hotelName,
      'TBOHotelCode': tboHotelCode,
      'StarRating': starRating,
      'AddressLine1': addressLine1,
      'AddressLine2': addressLine2,
      'CountryCode': countryCode,
      'Latitude': latitude,
      'Longitude': longitude,
      'City': city,
      'CityId': cityId,
      'CheckInDate': checkInDate,
      'InitialCheckInDate': initialCheckInDate,
      'CheckOutDate': checkOutDate,
      'InitialCheckOutDate': initialCheckOutDate,
      'LastCancellationDate': lastCancellationDate,
      'LastVoucherDate': lastVoucherDate,
      'NoOfRooms': noOfRooms,
      'BookingDate': bookingDate,
      'SpecialRequest': specialRequest,
      'IsDomestic': isDomestic,
      'BookingAllowedForRoamer': bookingAllowedForRoamer,
    };
  }
}

class ErrorDetail {
  final int? errorCode;
  final String? errorMessage;

  ErrorDetail({this.errorCode, this.errorMessage});

  factory ErrorDetail.fromJson(Map<String, dynamic> json) {
    return ErrorDetail(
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

class RoomDetail {
  final int? adultCount;
  final String? availabilityType;
  final int? childCount;
  final List<HotelPassengerDetail>? hotelPassenger;
  final bool? requireAllPaxDetails;
  final int? roomId;
  final int? roomStatus;
  final int? roomIndex;
  final String? roomTypeCode;
  final String? roomDescription;
  final String? roomTypeName;
  final String? ratePlanCode;
  final int? ratePlan;
  final bool? isPerStay;
  final PriceBreakUp? priceBreakUp;
  final dynamic roomPromotion;
  final List<String>? amenities;
  final String? smokingPreference;
  final List<dynamic>? bedTypes;
  final List<dynamic>? supplements;
  final String? lastCancellationDate;
  final List<CancelPolicy>? cancelPolicies;
  final dynamic cancellationPolicies;
  final String? cancellationPolicy;
  final String? inclusion;
  final String? lastVoucherDate;

  RoomDetail({
    this.adultCount,
    this.availabilityType,
    this.childCount,
    this.hotelPassenger,
    this.requireAllPaxDetails,
    this.roomId,
    this.roomStatus,
    this.roomIndex,
    this.roomTypeCode,
    this.roomDescription,
    this.roomTypeName,
    this.ratePlanCode,
    this.ratePlan,
    this.isPerStay,
    this.priceBreakUp,
    this.roomPromotion,
    this.amenities,
    this.smokingPreference,
    this.bedTypes,
    this.supplements,
    this.lastCancellationDate,
    this.cancelPolicies,
    this.cancellationPolicies,
    this.cancellationPolicy,
    this.inclusion,
    this.lastVoucherDate,
  });

  factory RoomDetail.fromJson(Map<String, dynamic> json) {
    return RoomDetail(
      adultCount: json['AdultCount'],
      availabilityType: json['AvailabilityType'],
      childCount: json['ChildCount'],
      hotelPassenger: json['HotelPassenger'] != null
          ? (json['HotelPassenger'] as List)
              .map((x) => HotelPassengerDetail.fromJson(x))
              .toList()
          : null,
      requireAllPaxDetails: json['RequireAllPaxDetails'],
      roomId: json['RoomId'],
      roomStatus: json['RoomStatus'],
      roomIndex: json['RoomIndex'],
      roomTypeCode: json['RoomTypeCode'],
      roomDescription: json['RoomDescription'],
      roomTypeName: json['RoomTypeName'],
      ratePlanCode: json['RatePlanCode'],
      ratePlan: json['RatePlan'],
      isPerStay: json['IsPerStay'],
      priceBreakUp: json['PriceBreakUp'] != null
          ? PriceBreakUp.fromJson(json['PriceBreakUp'])
          : null,
      roomPromotion: json['RoomPromotion'],
      amenities: json['Amenities'] != null
          ? List<String>.from(json['Amenities'])
          : null,
      smokingPreference: json['SmokingPreference'],
      bedTypes: json['BedTypes'],
      supplements: json['Supplements'],
      lastCancellationDate: json['LastCancellationDate'],
      cancelPolicies: json['CancelPolicies'] != null
          ? (json['CancelPolicies'] as List)
              .map((x) => CancelPolicy.fromJson(x))
              .toList()
          : null,
      cancellationPolicies: json['CancellationPolicies'],
      cancellationPolicy: json['CancellationPolicy'],
      inclusion: json['Inclusion'],
      lastVoucherDate: json['LastVoucherDate'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'AdultCount': adultCount,
      'AvailabilityType': availabilityType,
      'ChildCount': childCount,
      'HotelPassenger': hotelPassenger?.map((x) => x.toJson()).toList(),
      'RequireAllPaxDetails': requireAllPaxDetails,
      'RoomId': roomId,
      'RoomStatus': roomStatus,
      'RoomIndex': roomIndex,
      'RoomTypeCode': roomTypeCode,
      'RoomDescription': roomDescription,
      'RoomTypeName': roomTypeName,
      'RatePlanCode': ratePlanCode,
      'RatePlan': ratePlan,
      'IsPerStay': isPerStay,
      'PriceBreakUp': priceBreakUp?.toJson(),
      'RoomPromotion': roomPromotion,
      'Amenities': amenities,
      'SmokingPreference': smokingPreference,
      'BedTypes': bedTypes,
      'Supplements': supplements,
      'LastCancellationDate': lastCancellationDate,
      'CancelPolicies': cancelPolicies?.map((x) => x.toJson()).toList(),
      'CancellationPolicies': cancellationPolicies,
      'CancellationPolicy': cancellationPolicy,
      'Inclusion': inclusion,
      'LastVoucherDate': lastVoucherDate,
    };
  }
}

class HotelPassengerDetail {
  final int? age;
  final String? email;
  final dynamic fileDocument;
  final String? firstName;
  final String? gstCompanyAddress;
  final String? gstCompanyContactNumber;
  final String? gstCompanyEmail;
  final String? gstCompanyName;
  final String? gstNumber;
  final dynamic guardianDetail;
  final String? lastName;
  final bool? leadPassenger;
  final String? middleName;
  final String? pan;
  final String? passportExpDate;
  final String? passportIssueDate;
  final String? passportNo;
  final int? paxId;
  final int? paxType;
  final String? phoneno;
  final String? title;

  HotelPassengerDetail({
    this.age,
    this.email,
    this.fileDocument,
    this.firstName,
    this.gstCompanyAddress,
    this.gstCompanyContactNumber,
    this.gstCompanyEmail,
    this.gstCompanyName,
    this.gstNumber,
    this.guardianDetail,
    this.lastName,
    this.leadPassenger,
    this.middleName,
    this.pan,
    this.passportExpDate,
    this.passportIssueDate,
    this.passportNo,
    this.paxId,
    this.paxType,
    this.phoneno,
    this.title,
  });

  factory HotelPassengerDetail.fromJson(Map<String, dynamic> json) {
    return HotelPassengerDetail(
      age: json['Age'],
      email: json['Email'],
      fileDocument: json['FileDocument'],
      firstName: json['FirstName'],
      gstCompanyAddress: json['GSTCompanyAddress'],
      gstCompanyContactNumber: json['GSTCompanyContactNumber'],
      gstCompanyEmail: json['GSTCompanyEmail'],
      gstCompanyName: json['GSTCompanyName'],
      gstNumber: json['GSTNumber'],
      guardianDetail: json['GuardianDetail'],
      lastName: json['LastName'],
      leadPassenger: json['LeadPassenger'],
      middleName: json['MiddleName'],
      pan: json['PAN'],
      passportExpDate: json['PassportExpDate'],
      passportIssueDate: json['PassportIssueDate'],
      passportNo: json['PassportNo'],
      paxId: json['PaxId'],
      paxType: json['PaxType'],
      phoneno: json['Phoneno'],
      title: json['Title'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Age': age,
      'Email': email,
      'FileDocument': fileDocument,
      'FirstName': firstName,
      'GSTCompanyAddress': gstCompanyAddress,
      'GSTCompanyContactNumber': gstCompanyContactNumber,
      'GSTCompanyEmail': gstCompanyEmail,
      'GSTCompanyName': gstCompanyName,
      'GSTNumber': gstNumber,
      'GuardianDetail': guardianDetail,
      'LastName': lastName,
      'LeadPassenger': leadPassenger,
      'MiddleName': middleName,
      'PAN': pan,
      'PassportExpDate': passportExpDate,
      'PassportIssueDate': passportIssueDate,
      'PassportNo': passportNo,
      'PaxId': paxId,
      'PaxType': paxType,
      'Phoneno': phoneno,
      'Title': title,
    };
  }
}

class PriceBreakUp {
  final String? currencyCode;
  final double? roomRate;
  final double? roomTax;
  final double? roomExtraGuestCharges;
  final double? roomChildCharges;
  final double? serviceFee;
  final double? agentCommission;
  final List<TaxBreakup>? taxBreakup;

  PriceBreakUp({
    this.currencyCode,
    this.roomRate,
    this.roomTax,
    this.roomExtraGuestCharges,
    this.roomChildCharges,
    this.serviceFee,
    this.agentCommission,
    this.taxBreakup,
  });

  factory PriceBreakUp.fromJson(Map<String, dynamic> json) {
    return PriceBreakUp(
      currencyCode: json['CurrencyCode'],
      roomRate: json['RoomRate']?.toDouble(),
      roomTax: json['RoomTax']?.toDouble(),
      roomExtraGuestCharges: json['RoomExtraGuestCharges']?.toDouble(),
      roomChildCharges: json['RoomChildCharges']?.toDouble(),
      serviceFee: json['ServiceFee']?.toDouble(),
      agentCommission: json['AgentCommission']?.toDouble(),
      taxBreakup: json['TaxBreakup'] != null
          ? (json['TaxBreakup'] as List)
              .map((x) => TaxBreakup.fromJson(x))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'CurrencyCode': currencyCode,
      'RoomRate': roomRate,
      'RoomTax': roomTax,
      'RoomExtraGuestCharges': roomExtraGuestCharges,
      'RoomChildCharges': roomChildCharges,
      'ServiceFee': serviceFee,
      'AgentCommission': agentCommission,
      'TaxBreakup': taxBreakup?.map((x) => x.toJson()).toList(),
    };
  }
}

class TaxBreakup {
  final String? taxType;
  final double? taxAmount;

  TaxBreakup({this.taxType, this.taxAmount});

  factory TaxBreakup.fromJson(Map<String, dynamic> json) {
    return TaxBreakup(
      taxType: json['TaxType'],
      taxAmount: json['TaxAmount']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'TaxType': taxType,
      'TaxAmount': taxAmount,
    };
  }
}

class CancelPolicy {
  final double? cancellationCharge;
  final int? chargeType;
  final String? currency;
  final String? fromDate;
  final String? toDate;

  CancelPolicy({
    this.cancellationCharge,
    this.chargeType,
    this.currency,
    this.fromDate,
    this.toDate,
  });

  factory CancelPolicy.fromJson(Map<String, dynamic> json) {
    return CancelPolicy(
      cancellationCharge: json['CancellationCharge']?.toDouble(),
      chargeType: json['ChargeType'],
      currency: json['Currency'],
      fromDate: json['FromDate'],
      toDate: json['ToDate'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'CancellationCharge': cancellationCharge,
      'ChargeType': chargeType,
      'Currency': currency,
      'FromDate': fromDate,
      'ToDate': toDate,
    };
  }
}

class HotelItineraryTracking {
  final dynamic campaignId;
  final dynamic campaignName;
  final bool? isLovedByIndians;
  final bool? isSelectedFromSimilar;
  final dynamic itineraryTrackingJson;
  final int? searchType;

  HotelItineraryTracking({
    this.campaignId,
    this.campaignName,
    this.isLovedByIndians,
    this.isSelectedFromSimilar,
    this.itineraryTrackingJson,
    this.searchType,
  });

  factory HotelItineraryTracking.fromJson(Map<String, dynamic> json) {
    return HotelItineraryTracking(
      campaignId: json['CampaignId'],
      campaignName: json['CampaignName'],
      isLovedByIndians: json['IsLovedByIndians'],
      isSelectedFromSimilar: json['IsSelectedFromSimilar'],
      itineraryTrackingJson: json['ItineraryTrackingJson'],
      searchType: json['SearchType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'CampaignId': campaignId,
      'CampaignName': campaignName,
      'IsLovedByIndians': isLovedByIndians,
      'IsSelectedFromSimilar': isSelectedFromSimilar,
      'ItineraryTrackingJson': itineraryTrackingJson,
      'SearchType': searchType,
    };
  }
}

