class PgListResponse {
  final String status;
  final String errorMsg;
  final List<PgItem> pgList;

  PgListResponse({
    required this.status,
    required this.errorMsg,
    required this.pgList,
  });

  factory PgListResponse.fromJson(Map<String, dynamic> json) {
    return PgListResponse(
      status: json['status'] ?? '',
      errorMsg: json['ErrorMsg'] ?? '',
      pgList: (json['PGList'] as List<dynamic>?)
              ?.map((item) => PgItem.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'ErrorMsg': errorMsg,
      'PGList': pgList.map((item) => item.toJson()).toList(),
    };
  }
}

class PgItem {
  // final String? phonepeQR;
  // final String? easebuzz;
  // final String? payUPG;
  // final String? cashFree;
  // final String? nimbbl;

  final String? PGCode;
  final String? PGName;
  final Map<String, dynamic> _rawData; // Store raw data for dynamic keys

  PgItem({
    // this.phonepeQR,
    // this.easebuzz,
    // this.payUPG,
    // this.cashFree,
    // this.nimbbl,
    this.PGCode,
    this.PGName,
    Map<String, dynamic>? rawData,
  }) : _rawData = rawData ?? {};

  factory PgItem.fromJson(Map<String, dynamic> json) {
    return PgItem(
      // phonepeQR: json['PhonepeQR'],
      // easebuzz: json['Easebuzz'],
      // payUPG: json['PayUPG'],
      // cashFree: json['CashFree'],
      // nimbbl: json['Nimbbl'],
      PGCode: json['PGCode'],
      PGName: json['PGName'],
      rawData: json,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // if (phonepeQR != null) 'PhonepeQR': phonepeQR,
      // if (easebuzz != null) 'Easebuzz': easebuzz,
      // if (payUPG != null) 'PayUPG': payUPG,
      // if (cashFree != null) 'CashFree': cashFree,
      // if (nimbbl != null) 'Nimbbl': nimbbl,
      if (PGCode != null) 'PGCode': PGCode,
      if (PGName != null) 'PGName': PGName,
    };
  }

  // Get the first non-null value as the payment gateway name
  String get paymentGatewayName {
    if (_rawData.isNotEmpty) {
      return _rawData.values.first.toString();
    }
    // if (phonepeQR != null) return phonepeQR!;
    // if (easebuzz != null) return easebuzz!;
    // if (payUPG != null) return payUPG!;
    // if (cashFree != null) return cashFree!;
    // if (nimbbl != null) return nimbbl!;
    if (PGCode != null) return PGCode!;
    if (PGName != null) return PGName!;
    return 'Unknown';
  }

  // Get the key name
  String get keyName {
    if (_rawData.isNotEmpty) {
      return _rawData.keys.first;
    }
    // if (phonepeQR != null) return 'PhonepeQR';
    // if (easebuzz != null) return 'Easebuzz';
    // if (payUPG != null) return 'PayUPG';
    // if (cashFree != null) return 'CashFree';
    // if (nimbbl != null) return 'Nimbbl';
    if (PGCode != null) return 'PGCode';
    if (PGName != null) return 'PGName';
    return 'Unknown';
  }
}
