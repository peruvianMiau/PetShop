import 'package:petshop/core/session/session_store.dart';
import 'package:petshop/features/auth/domain/auth_repository.dart';
import 'package:petshop/features/auth/infrastructure/remote/auth_api.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApi _api;
  final SessionStore _session;

  const AuthRepositoryImpl({
    required AuthApi api,
    required SessionStore session,
  })  : _api = api,
        _session = session;

  @override
  Future<void> login(String email, String password) async {
    final dto = await _api.login(email, password);
    _session.token = dto.token;
  }
}
