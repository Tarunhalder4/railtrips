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



final GetTrainPaymentResponse fakePaymentResponse =
GetTrainPaymentResponse(
  pageNumber: 1,
  size: 20,
  total: 20,
  pages: 1,
  items: [
    TrainPaymentItem(
      id: 1,
      order: 'PAY10001',
      trainNumber: '12155',
      trainName: 'Bhopal Express',
      from: 'BPL',
      to: 'NDLS',
      date: '2026-10-15',
      classCode: '3A',
      amountPaise: 125000,
      status: 'SUCCESS',
    ),
    TrainPaymentItem(
      id: 2,
      order: 'PAY10002',
      trainNumber: '12002',
      trainName: 'Shatabdi Express',
      from: 'NDLS',
      to: 'BPL',
      date: '2026-10-16',
      classCode: 'CC',
      amountPaise: 85000,
      status: 'PENDING',
    ),
    TrainPaymentItem(
      id: 3,
      order: 'PAY10003',
      trainNumber: '12627',
      trainName: 'Karnataka Express',
      from: 'NDLS',
      to: 'SBC',
      date: '2026-10-17',
      classCode: '2A',
      amountPaise: 245000,
      status: 'SUCCESS',
    ),
    TrainPaymentItem(
      id: 4,
      order: 'PAY10004',
      trainNumber: '12951',
      trainName: 'Mumbai Rajdhani',
      from: 'NDLS',
      to: 'MMCT',
      date: '2026-10-18',
      classCode: '3A',
      amountPaise: 185000,
      status: 'FAILED',
    ),
    TrainPaymentItem(
      id: 5,
      order: 'PAY10005',
      trainNumber: '12050',
      trainName: 'Gatimaan Express',
      from: 'AGC',
      to: 'NZM',
      date: '2026-10-19',
      classCode: 'CC',
      amountPaise: 75000,
      status: 'SUCCESS',
    ),
    TrainPaymentItem(
      id: 6,
      order: 'PAY10006',
      trainNumber: '11058',
      trainName: 'Amritsar Express',
      from: 'ASR',
      to: 'NDLS',
      date: '2026-10-20',
      classCode: 'SL',
      amountPaise: 45000,
      status: 'PENDING',
    ),
    TrainPaymentItem(
      id: 7,
      order: 'PAY10007',
      trainNumber: '12802',
      trainName: 'Purushottam Express',
      from: 'NDLS',
      to: 'PURI',
      date: '2026-10-21',
      classCode: '3A',
      amountPaise: 165000,
      status: 'SUCCESS',
    ),
    TrainPaymentItem(
      id: 8,
      order: 'PAY10008',
      trainNumber: '12295',
      trainName: 'Sanghamitra Express',
      from: 'BNC',
      to: 'DNR',
      date: '2026-10-22',
      classCode: '2A',
      amountPaise: 220000,
      status: 'FAILED',
    ),
    TrainPaymentItem(
      id: 9,
      order: 'PAY10009',
      trainNumber: '12616',
      trainName: 'Grand Trunk Express',
      from: 'NDLS',
      to: 'MAS',
      date: '2026-10-23',
      classCode: 'SL',
      amountPaise: 62000,
      status: 'SUCCESS',
    ),
    TrainPaymentItem(
      id: 10,
      order: 'PAY10010',
      trainNumber: '12137',
      trainName: 'Punjab Mail',
      from: 'CSMT',
      to: 'FZR',
      date: '2026-10-24',
      classCode: '3A',
      amountPaise: 155000,
      status: 'CANCELLED',
    ),
    TrainPaymentItem(
      id: 11,
      order: 'PAY10011',
      trainNumber: '12009',
      trainName: 'Shatabdi Express',
      from: 'MMCT',
      to: 'ADI',
      date: '2026-10-25',
      classCode: 'CC',
      amountPaise: 95000,
      status: 'SUCCESS',
    ),
    TrainPaymentItem(
      id: 12,
      order: 'PAY10012',
      trainNumber: '12810',
      trainName: 'Howrah Mail',
      from: 'HWH',
      to: 'CSMT',
      date: '2026-10-26',
      classCode: '2A',
      amountPaise: 210000,
      status: 'PENDING',
    ),
    TrainPaymentItem(
      id: 13,
      order: 'PAY10013',
      trainNumber: '12302',
      trainName: 'Kolkata Rajdhani',
      from: 'HWH',
      to: 'NDLS',
      date: '2026-10-27',
      classCode: '3A',
      amountPaise: 195000,
      status: 'SUCCESS',
    ),
    TrainPaymentItem(
      id: 14,
      order: 'PAY10014',
      trainNumber: '12650',
      trainName: 'Karnataka Sampark Kranti',
      from: 'YPR',
      to: 'NDLS',
      date: '2026-10-28',
      classCode: 'SL',
      amountPaise: 58000,
      status: 'FAILED',
    ),
    TrainPaymentItem(
      id: 15,
      order: 'PAY10015',
      trainNumber: '12424',
      trainName: 'Dibrugarh Rajdhani',
      from: 'NDLS',
      to: 'DBRG',
      date: '2026-10-29',
      classCode: '2A',
      amountPaise: 265000,
      status: 'SUCCESS',
    ),
    TrainPaymentItem(
      id: 16,
      order: 'PAY10016',
      trainNumber: '12189',
      trainName: 'Mahakaushal Express',
      from: 'JBP',
      to: 'NZM',
      date: '2026-10-30',
      classCode: '3A',
      amountPaise: 135000,
      status: 'PENDING',
    ),
    TrainPaymentItem(
      id: 17,
      order: 'PAY10017',
      trainNumber: '19302',
      trainName: 'Yesvantpur Express',
      from: 'YPR',
      to: 'INDB',
      date: '2026-10-31',
      classCode: 'SL',
      amountPaise: 52000,
      status: 'SUCCESS',
    ),
    TrainPaymentItem(
      id: 18,
      order: 'PAY10018',
      trainNumber: '12441',
      trainName: 'Bilaspur Rajdhani',
      from: 'NDLS',
      to: 'BSP',
      date: '2026-11-01',
      classCode: '3A',
      amountPaise: 175000,
      status: 'CANCELLED',
    ),
    TrainPaymentItem(
      id: 19,
      order: 'PAY10019',
      trainNumber: '22177',
      trainName: 'Mahanagari Express',
      from: 'CSMT',
      to: 'BSBS',
      date: '2026-11-02',
      classCode: 'SL',
      amountPaise: 48000,
      status: 'SUCCESS',
    ),
    TrainPaymentItem(
      id: 20,
      order: 'PAY10020',
      trainNumber: '12555',
      trainName: 'Gorakhdham Express',
      from: 'GKP',
      to: 'HWH',
      date: '2026-11-03',
      classCode: '3A',
      amountPaise: 145000,
      status: 'PENDING',
    ),
  ],
);
