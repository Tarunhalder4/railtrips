class OrderStatusResponse {
  final String status;
  final String errorMsg;
  final PaymentData? payment;

  OrderStatusResponse({
    required this.status,
    required this.errorMsg,
    this.payment,
  });

  factory OrderStatusResponse.fromJson(Map<String, dynamic> json) {
    return OrderStatusResponse(
      status: json['status'] ?? '',
      errorMsg: json['errorMsg'] ?? '',
      payment: json['payment'] != null
          ? PaymentData.fromJson(json['payment'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'errorMsg': errorMsg,
      'payment': payment?.toJson(),
    };
  }
}

class PaymentData {
  final String orderId;
  final String? rrn;
  final String? datetime;
  final String status; // success, failed, pending
  final String? paymentId;
  final String? transactionId;
  final String? email;
  final String? amount;
  final String? surCharge;
  final String? method;
  final String? message;

  PaymentData({
    required this.orderId,
    this.rrn,
    this.datetime,
    required this.status,
    this.paymentId,
    this.transactionId,
    this.email,
    this.amount,
    this.surCharge,
    this.method,
    this.message,
  });

  factory PaymentData.fromJson(Map<String, dynamic> json) {
    return PaymentData(
      orderId: json['orderId'] ?? '',
      rrn: json['rrn'],
      datetime: json['datetime'],
      status: json['status'] ?? '',
      paymentId: json['paymentId'],
      transactionId: json['transactionId'],
      email: json['email'],
      amount: json['amount'],
      surCharge: json['surCharge'],
      method: json['method'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'rrn': rrn,
      'datetime': datetime,
      'status': status,
      'paymentId': paymentId,
      'transactionId': transactionId,
      'email': email,
      'amount': amount,
      'surCharge': surCharge,
      'method': method,
      'message': message,
    };
  }
}

