class TokenResponse {
  final String token;
  final String agentId;
  final String expires;

  TokenResponse({
    required this.token,
    required this.agentId,
    required this.expires,
  });

  factory TokenResponse.fromJson(Map<String, dynamic> json) {
    return TokenResponse(
      token: json['token'] ?? '',
      agentId: json['agentId'] ?? '',
      expires: json['expires'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'agentId': agentId,
      'expires': expires,
    };
  }
}
