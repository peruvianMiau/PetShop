import 'package:petshop/features/auth/domain/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;

  const LoginUseCase({required AuthRepository repository})
      : _repository = repository;

  Future<void> execute(String email, String password) {
    return _repository.login(email, password);
  }
}
