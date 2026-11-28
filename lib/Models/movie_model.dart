class MovieModel {
  final String message;
  final bool status;
  final List<Movies> movies;

  new({required this.message, required this.status, required this.movies});
  factory MovieModel.fromjson(Map json) {
    final templist = json["data"]
        .map<Movies>(
          (mov) => Movies(
            id: mov["id"],
            name: mov["name"],
            poster: mov["poster"],
            showDate: mov["showDate"],
            showTime: mov["showTime"],
            seats: mov["seats"]
                .map<Seats>(
                  (seat) => Seats(
                    seatId: seat["seatId"],
                    status: seat["status"],
                    seatNumber: seat["seatNumber"],
                    bookingId: seat["bookingId"],
                    customerName: seat["customerName"],
                  ),
                )
                .toList(),
          ),
        )
        .toList();
    return MovieModel(
      message: json["message"],
      status: json["status"],
      movies: templist,
    );
  }
}

class Movies {
  final int id;
  final String name;
  final String poster;
  final String showDate;
  final String showTime;
  final List<Seats> seats;

  new({
    required this.id,
    required this.name,
    required this.poster,
    required this.showDate,
    required this.showTime,
    required this.seats,
  });
}

class Seats {
  final int seatId;
  final int? bookingId;
  final String status;
  final String? customerName;
  final String seatNumber;

  new({
    required this.seatId,
    this.bookingId,
    required this.status,
    this.customerName,
    required this.seatNumber,
  });
}
