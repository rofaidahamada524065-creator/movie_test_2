import 'package:dio/dio.dart';
import 'package:movie_test_2/Models/movie_model.dart';

class MovieGetall {
  static Dio dio = Dio();
  static Future<MovieModel> GetAllRequest() async {
    try {
      Response response = await dio.get(
        "https://apimovie.runasp.net/api/Movies",
      );
      return MovieModel.fromjson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("error : ${other.toString()}");
    }
  }
}
