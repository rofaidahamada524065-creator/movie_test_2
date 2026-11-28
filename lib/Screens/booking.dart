import 'package:flutter/material.dart';
import 'package:movie_test_2/Models/movie_model.dart';
import 'package:movie_test_2/Provider/movie_provider_getall.dart';
import 'package:movie_test_2/Screens/add.dart';
import 'package:movie_test_2/Screens/update.dart';
import 'package:movie_test_2/Widgets/movie_custom.dart';
import 'package:provider/provider.dart';

class Booking extends StatelessWidget {
  final Movies movies;

  const new({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 8, 15, 157),
        title: Text(
          "Booking",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
      ),
      body: Column(
        children: [
          MovieCustom(movies: movies, isclick: false),
          Text("Select Your Seats..", style: TextStyle(fontWeight: .bold)),
          Expanded(
            child: Consumer<MovieProviderGetall>(
              builder: (context, value, child) {
                final data = value.movie?.movies;
                if (data == null) {
                  return Center();
                } else {
                  final movie = data.firstWhere((test) => test.id == movies.id);
                  final seat = movie.seats;

                  return GridView.builder(
                    itemCount: seat.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 5,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                    ),

                    itemBuilder: (context, index) {
                      final oneseat = seat[index];
                      return InkWell(
                        onTap: () {
                          if (oneseat.status == "Available") {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    Add(movies: movie, seat: oneseat),
                              ),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    Update(movies: movies, seat: oneseat),
                              ),
                            );
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: oneseat.status != "Available"
                                ? Colors.red
                                : Colors.amberAccent,
                          ),
                          child: Center(child: Text("${oneseat.seatNumber}")),
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
