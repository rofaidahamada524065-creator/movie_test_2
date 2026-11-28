import 'package:flutter/material.dart';
import 'package:movie_test_2/Services/movies_crad_services.dart';

class MovieCradProvider extends ChangeNotifier {
  Future<void> Add({
    required String customerName,
    required int seatId,
    required int movieId,
  }) async {
    await MoviesCradServices.Post(
      customerName: customerName,
      seatId: seatId,
      movieId: movieId,
    );
    notifyListeners();
  }

  Future<void> Update({
    required String customerName,
    required int bookingId,
  }) async {
    await MoviesCradServices.Put(
      customerName: customerName,
      bookingId: bookingId,
    );
    notifyListeners();
  }

  Future<void> Delete({required int bookingId}) async {
    await MoviesCradServices.Remove(bookingId: bookingId);
    notifyListeners();
  }
}
