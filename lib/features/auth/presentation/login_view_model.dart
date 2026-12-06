import 'package:flutter/material.dart';
import 'package:petshop/core/errors/api_exception.dart';
import 'package:petshop/features/auth/application/login_use_case.dart';

class LoginViewModel extends ChangeNotifier {
  final LoginUseCase _login;

  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  LoginViewModel({required LoginUseCase login}) : _login = login;

  /// Returns true when the login succeeds.
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _login.execute(email.trim(), password);
      return true;
    } catch (e) {
      _errorMessage = errorToMessage(e);
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
