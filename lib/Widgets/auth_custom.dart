import 'package:flutter/material.dart';

class AuthCustom extends StatelessWidget {
  final IconData Picon;
  final IconData? Sicon;
  final String title;
  TextEditingController controler = TextEditingController();

  new({
    super.key,
    required this.Picon,
    this.Sicon,
    required this.title,
    required this.controler,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75,
      width: 300,
      child: TextFormField(
        controller: controler,
        decoration: InputDecoration(
          labelText: title,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please enter the ${title}";
          }
        },
      ),
    );
  }
}
