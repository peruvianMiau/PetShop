import 'package:petshop/core/constants/api_constants.dart';
import 'package:petshop/core/network/api_client.dart';
import 'package:petshop/features/auth/infrastructure/remote/login_response_dto.dart';

class AuthApi {
  final ApiClient _client;

  const AuthApi({required ApiClient client}) : _client = client;

  Future<LoginResponseDto> login(String email, String password) async {
    final json = await _client.post(ApiConstants.loginPath, {
      'email': email,
      'password': password,
    });
    return LoginResponseDto.fromJson(json as Map<String, dynamic>);
  }
}
