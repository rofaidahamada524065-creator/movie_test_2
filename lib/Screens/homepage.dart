import 'package:flutter/material.dart';
import 'package:movie_test_2/Provider/movie_provider_getall.dart';
import 'package:movie_test_2/Widgets/movie_custom.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 8, 15, 157),
        title: Text(
          "Movies",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
      ),
      body: Consumer<MovieProviderGetall>(
        builder: (context, value, child) {
          final data = value.movie?.movies;
          if (data == null) {
            value.GetAll();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.separated(
              itemBuilder: (context, index) =>
                  MovieCustom(movies: data[index], isclick: true),
              separatorBuilder: (context, index) => SizedBox(height: 20),
              itemCount: data.length,
            );
          }
        },
      ),
    );
  }
}
