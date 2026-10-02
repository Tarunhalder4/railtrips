class CreateOrderResponse {
  final String status;
  final String errorMsg;
  final CreateOrderData? data;

  CreateOrderResponse({
    required this.status,
    required this.errorMsg,
    this.data,
  });

  factory CreateOrderResponse.fromJson(Map<String, dynamic> json) {
    return CreateOrderResponse(
      status: json['status'] ?? '',
      errorMsg: json['errorMsg'] ?? '',
      data: json['data'] != null
          ? CreateOrderData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'errorMsg': errorMsg,
      'data': data?.toJson(),
    };
  }
}

class CreateOrderData {
  final String orderId;
  final String? redirectUrl;
  final String? qrLink;

  CreateOrderData({
    required this.orderId,
    this.redirectUrl,
    this.qrLink,
  });

  factory CreateOrderData.fromJson(Map<String, dynamic> json) {
    return CreateOrderData(
      orderId: json['orderId'] ?? '',
      redirectUrl: json['redirectUrl'],
      qrLink: json['qr_link'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'redirectUrl': redirectUrl,
      'qr_link': qrLink,
    };
  }
}

