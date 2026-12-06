class LoginResponseDto {
  final String token;

  const LoginResponseDto({required this.token});

  factory LoginResponseDto.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map ? json['data'] as Map : json;
    final token = data['token'] ?? data['accessToken'] ?? data['access_token'];
    return LoginResponseDto(token: (token ?? '').toString());
  }
}
