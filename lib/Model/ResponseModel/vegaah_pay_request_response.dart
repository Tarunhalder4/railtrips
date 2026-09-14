class VegaahPayRequestResponse {
  final bool success;
  final String message;
  final String redirectUrl;
  final VegaahResponse vegaahResponse;

  VegaahPayRequestResponse({
    required this.success,
    required this.message,
    required this.redirectUrl,
    required this.vegaahResponse,
  });

  factory VegaahPayRequestResponse.fromJson(Map<String, dynamic> json) {
    return VegaahPayRequestResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      redirectUrl: json['redirectUrl'] ?? '',
      vegaahResponse: VegaahResponse.fromJson(json['vegaahResponse'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'redirectUrl': redirectUrl,
      'vegaahResponse': vegaahResponse.toJson(),
    };
  }
}

class VegaahResponse {
  final OrderDetails orderDetails;
  final String responseDescription;
  final String transactionDateTime;
  final PaymentLink paymentLink;
  final String terminalId;
  final AdditionalDetails additionalDetails;
  final String transactionId;
  final AmountDetails amountDetails;
  final String responseCode;

  VegaahResponse({
    required this.orderDetails,
    required this.responseDescription,
    required this.transactionDateTime,
    required this.paymentLink,
    required this.terminalId,
    required this.additionalDetails,
    required this.transactionId,
    required this.amountDetails,
    required this.responseCode,
  });

  factory VegaahResponse.fromJson(Map<String, dynamic> json) {
    return VegaahResponse(
      orderDetails: OrderDetails.fromJson(json['orderDetails'] ?? {}),
      responseDescription: json['responseDescription'] ?? '',
      transactionDateTime: json['transactionDateTime'] ?? '',
      paymentLink: PaymentLink.fromJson(json['paymentLink'] ?? {}),
      terminalId: json['terminalId'] ?? '',
      additionalDetails: AdditionalDetails.fromJson(json['additionalDetails'] ?? {}),
      transactionId: json['transactionId'] ?? '',
      amountDetails: AmountDetails.fromJson(json['amountDetails'] ?? {}),
      responseCode: json['responseCode'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderDetails': orderDetails.toJson(),
      'responseDescription': responseDescription,
      'transactionDateTime': transactionDateTime,
      'paymentLink': paymentLink.toJson(),
      'terminalId': terminalId,
      'additionalDetails': additionalDetails.toJson(),
      'transactionId': transactionId,
      'amountDetails': amountDetails.toJson(),
      'responseCode': responseCode,
    };
  }
}

class OrderDetails {
  final String orderId;

  OrderDetails({required this.orderId});

  factory OrderDetails.fromJson(Map<String, dynamic> json) {
    return OrderDetails(
      orderId: json['orderId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
    };
  }
}

class PaymentLink {
  final String linkUrl;

  PaymentLink({required this.linkUrl});

  factory PaymentLink.fromJson(Map<String, dynamic> json) {
    return PaymentLink(
      linkUrl: json['linkUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'linkUrl': linkUrl,
    };
  }
}

class AdditionalDetails {
  final String userData;

  AdditionalDetails({required this.userData});

  factory AdditionalDetails.fromJson(Map<String, dynamic> json) {
    return AdditionalDetails(
      userData: json['userData'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userData': userData,
    };
  }
}

class AmountDetails {
  final String amount;
  final String originalAmount;

  AmountDetails({required this.amount, required this.originalAmount});

  factory AmountDetails.fromJson(Map<String, dynamic> json) {
    return AmountDetails(
      amount: json['amount'] ?? '',
      originalAmount: json['originalAmount'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'originalAmount': originalAmount,
    };
  }
}



