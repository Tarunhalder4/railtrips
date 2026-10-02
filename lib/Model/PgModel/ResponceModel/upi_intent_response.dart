class UpiIntentResponse {
  final bool success;
  final String message;
  final String upiIntent;

  UpiIntentResponse({
    required this.success,
    required this.message,
    required this.upiIntent,
  });

  factory UpiIntentResponse.fromJson(Map<String, dynamic> json) {
    return UpiIntentResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      upiIntent: json['upiIntent'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'upiIntent': upiIntent,
    };
  }
}
