import 'package:flutter/widgets.dart';
import 'package:movie_test_2/Models/auth_model.dart';
import 'package:movie_test_2/Services/auth_services.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;
  Future<bool> SignUp({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final sign = await AuthServices.SignUpRequest(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
    notifyListeners();
    authModel = sign;
    return sign.status;
  }

  Future<bool> Login({required String email, required String password}) async {
    final login = await AuthServices.LoginRequest(
      email: email,
      password: password,
    );
    notifyListeners();
    authModel = login;
    return login.status;
  }
}
