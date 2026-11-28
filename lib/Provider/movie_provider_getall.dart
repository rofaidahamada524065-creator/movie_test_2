import 'package:flutter/material.dart';
import 'package:movie_test_2/Models/movie_model.dart';
import 'package:movie_test_2/Services/movie_getall.dart';

class MovieProviderGetall extends ChangeNotifier {
  MovieModel? movie;
  Future<void> GetAll() async {
    movie = await MovieGetall.GetAllRequest();
    notifyListeners();
  }
}
