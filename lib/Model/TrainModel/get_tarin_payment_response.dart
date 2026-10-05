class GetTrainPaymentResponse {
  final int pageNumber;
  final int size;
  final int total;
  final int pages;
  final List<TrainPaymentItem> items;

  GetTrainPaymentResponse({
    required this.pageNumber,
    required this.size,
    required this.total,
    required this.pages,
    required this.items,
  });

  factory GetTrainPaymentResponse.fromJson(
      Map<String, dynamic> json,
      ) {
    return GetTrainPaymentResponse(
      pageNumber: json['pageNumber'] ?? 0,
      size: json['size'] ?? 0,
      total: json['total'] ?? 0,
      pages: json['pages'] ?? 0,
      items: (json['items'] as List<dynamic>? ?? [])
          .map((e) => TrainPaymentItem.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pageNumber': pageNumber,
      'size': size,
      'total': total,
      'pages': pages,
      'items': items.map((e) => e.toJson()).toList(),
    };
  }
}

class TrainPaymentItem {
  final int id;
  final String order;
  final String trainNumber;
  final String trainName;
  final String from;
  final String to;
  final String date;
  final String classCode;
  final int amountPaise;
  final String status;

  TrainPaymentItem({
    required this.id,
    required this.order,
    required this.trainNumber,
    required this.trainName,
    required this.from,
    required this.to,
    required this.date,
    required this.classCode,
    required this.amountPaise,
    required this.status,
  });

  factory TrainPaymentItem.fromJson(Map<String, dynamic> json) {
    return TrainPaymentItem(
      id: json['id'] ?? 0,
      order: json['order'] ?? '',
      trainNumber: json['trainNumber'] ?? '',
      trainName: json['trainName'] ?? '',
      from: json['from'] ?? '',
      to: json['to'] ?? '',
      date: json['date'] ?? '',
      classCode: json['classCode'] ?? '',
      amountPaise: json['amountPaise'] ?? 0,
      status: json['status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order': order,
      'trainNumber': trainNumber,
      'trainName': trainName,
      'from': from,
      'to': to,
      'date': date,
      'classCode': classCode,
      'amountPaise': amountPaise,
      'status': status,
    };
  }
}