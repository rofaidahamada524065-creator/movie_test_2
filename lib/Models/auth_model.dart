class AuthModel {
  final String massege;
  final bool status;

  new({required this.massege, required this.status});

  factory AuthModel.fromjson(Map json) {
    return AuthModel(massege: json["message"], status: json["status"]);
  }
}
