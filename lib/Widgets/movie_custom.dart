import 'package:flutter/material.dart';
import 'package:movie_test_2/Models/movie_model.dart';
import 'package:movie_test_2/Screens/booking.dart';

class MovieCustom extends StatelessWidget {
  final Movies movies;
  final bool isclick;

  const new({super.key, required this.movies, this.isclick = true});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Booking(movies: movies)),
        );
      },
      child: Card(
        elevation: 10,

        child: Row(
          children: [
            Container(
              width: 100,
              height: 100,
              child: Image.network(movies.poster),
            ),
            Column(
              crossAxisAlignment: .start,
              mainAxisAlignment: .start,
              children: [
                Text(movies.name, style: TextStyle(fontWeight: .bold)),
                Row(
                  children: [
                    Icon(
                      Icons.event,
                      color: isclick ? Colors.black : Colors.brown,
                    ),
                    Text(movies.showDate),
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      Icons.timer_outlined,
                      color: isclick ? Colors.black : Colors.brown,
                    ),
                    Text(movies.showTime),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
