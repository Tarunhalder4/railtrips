class LoginOrSignupResponse {
  final bool sent;
  final String mode;

  LoginOrSignupResponse({
    required this.sent,
    required this.mode,
  });

  factory LoginOrSignupResponse.fromJson(Map<String, dynamic> json) {
    return LoginOrSignupResponse(
      sent: json['sent'] ?? false,
      mode: json['mode'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sent': sent,
      'mode': mode,
    };
  }
}