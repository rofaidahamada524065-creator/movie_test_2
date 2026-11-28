import 'package:flutter/material.dart';
import 'package:movie_test_2/Models/movie_model.dart';
import 'package:movie_test_2/Provider/movie_crad_provider.dart';
import 'package:movie_test_2/Provider/movie_provider_getall.dart';
import 'package:provider/provider.dart';

class Add extends StatelessWidget {
  final Movies movies;
  final Seats seat;

  new({super.key, required this.movies, required this.seat});
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final getall = context.read<MovieProviderGetall>();
    final crad = context.read<MovieCradProvider>();
    final controler = TextEditingController();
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
          Card(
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
                    Row(children: [Icon(Icons.event), Text(movies.showDate)]),
                    Row(
                      children: [
                        Icon(Icons.timer_outlined),
                        Text(movies.showTime),
                      ],
                    ),
                    Row(
                      children: [
                        Text("Seat Number : "),
                        Text(
                          seat.seatNumber,
                          style: TextStyle(
                            color: Colors.amberAccent,
                            fontWeight: .bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Form(
            key: formkey,
            child: TextFormField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please Enter the name";
                }
              },
              controller: controler,
              decoration: InputDecoration(
                labelText: "CustomerName",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          SizedBox(height: 200),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      await crad.Add(
                        customerName: controler.text,
                        seatId: seat.seatId,
                        movieId: movies.id,
                      );
                      await getall.GetAll();
                      Navigator.pop(context);
                    }
                  },
                  child: Text("Add"),
                ),
              ),

              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    await getall.GetAll();
                    Navigator.pop(context);
                  },
                  child: Text("Cancel"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
