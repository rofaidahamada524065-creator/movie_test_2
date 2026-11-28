import 'package:dio/dio.dart';
import 'package:movie_test_2/Models/auth_model.dart';

class AuthServices {
  static Dio dio = Dio();
  static Future<AuthModel> SignUpRequest({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://elsewedyteam.runasp.net/api/Register/AddUser",
        data: {
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
        },
      );
      return AuthModel.fromjson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error : ${other.toString()}");
    }
  }

  static Future<AuthModel> LoginRequest({
    required String email,

    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://elsewedyteam.runasp.net/api/Login/CheckUser",
        data: {"email": email, "password": password},
      );
      return AuthModel.fromjson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error : ${other.toString()}");
    }
  }
}
