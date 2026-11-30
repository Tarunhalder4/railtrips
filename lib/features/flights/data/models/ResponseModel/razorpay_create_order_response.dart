class RazorpayCreateOrderResponse {
  final RazorpayOrderData? data;
  final String? message;
  final String? status;

  RazorpayCreateOrderResponse({
    this.data,
    this.message,
    this.status,
  });

  factory RazorpayCreateOrderResponse.fromJson(Map<String, dynamic> json) {
    return RazorpayCreateOrderResponse(
      data: json['data'] != null
          ? RazorpayOrderData.fromJson(json['data'])
          : null,
      message: json['message'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data?.toJson(),
      'message': message,
      'status': status,
    };
  }
}

class RazorpayOrderData {
  final int? amount;
  final int? createdAt;
  final String? currency;
  final String? orderId;
  final String? receipt;
  final String? status;

  RazorpayOrderData({
    this.amount,
    this.createdAt,
    this.currency,
    this.orderId,
    this.receipt,
    this.status,
  });

  factory RazorpayOrderData.fromJson(Map<String, dynamic> json) {
    return RazorpayOrderData(
      amount: json['amount'],
      createdAt: json['created_at'],
      currency: json['currency'],
      orderId: json['order_id'],
      receipt: json['receipt'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'created_at': createdAt,
      'currency': currency,
      'order_id': orderId,
      'receipt': receipt,
      'status': status,
    };
  }
}


