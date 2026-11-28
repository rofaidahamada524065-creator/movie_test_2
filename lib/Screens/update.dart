import 'package:flutter/material.dart';
import 'package:movie_test_2/Models/movie_model.dart';
import 'package:movie_test_2/Provider/movie_crad_provider.dart';
import 'package:movie_test_2/Provider/movie_provider_getall.dart';
import 'package:provider/provider.dart';

class Update extends StatelessWidget {
  final Movies movies;
  final Seats seat;
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  new({super.key, required this.movies, required this.seat});

  @override
  Widget build(BuildContext context) {
    final getall = context.read<MovieProviderGetall>();
    final crad = context.read<MovieCradProvider>();
    final controler = TextEditingController(text: seat.customerName);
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
                  return "Please Enter the CustomerName";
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
          SizedBox(height: 350),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      await crad.Update(
                        customerName: controler.text,
                        bookingId: seat.bookingId ?? -1,
                      );
                      await getall.GetAll();
                      Navigator.pop(context);
                    }
                  },
                  child: Text("Update"),
                ),
              ),

              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    crad.Delete(bookingId: seat.bookingId ?? -1);
                    await getall.GetAll();
                    Navigator.pop(context);
                  },
                  child: Text("Delete"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
