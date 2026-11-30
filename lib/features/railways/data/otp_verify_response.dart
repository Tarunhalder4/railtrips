class OtpVerifyResponse {
  final String token;
  final String expires;
  final int id;
  final String name;
  final String email;

  OtpVerifyResponse({
    required this.token,
    required this.expires,
    required this.id,
    required this.name,
    required this.email,
  });

  factory OtpVerifyResponse.fromJson(Map<String, dynamic> json) {
    return OtpVerifyResponse(
      token: json['token'] ?? '',
      expires: json['expires'] ?? '',
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'expires': expires,
      'id': id,
      'name': name,
      'email': email,
    };
  }
}