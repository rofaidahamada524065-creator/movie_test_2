import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class MoviesCradServices {
  static Dio dio = Dio();
  static Future<void> Post({
    required String customerName,
    required int seatId,
    required int movieId,
  }) async {
    await dio.post(
      "https://apimovie.runasp.net/api/Bookings",
      data: {
        "CustomerName": customerName,
        "seatId": seatId,
        "movieId": movieId,
      },
    );
  }

  static Future<void> Put({
    required String customerName,
    required int bookingId,
  }) async {
    await dio.put(
      "https://apimovie.runasp.net/api/Bookings/$bookingId",
      data: {"CustomerName": customerName},
    );
  }

  static Future<void> Remove({required int bookingId}) async {
    await dio.delete("https://apimovie.runasp.net/api/Bookings/$bookingId");
  }
}
