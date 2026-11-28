import 'package:flutter/material.dart';
import 'package:movie_test_2/Provider/auth_Provider.dart';
import 'package:movie_test_2/Screens/login.dart';
import 'package:movie_test_2/Widgets/auth_custom.dart';
import 'package:provider/provider.dart';

class Signup extends StatelessWidget {
  new({super.key});
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController phone = TextEditingController();
  GlobalKey<FormState> forkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final object = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Form(
          key: forkey,
          child: Center(
            child: Column(
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,
              children: [
                Text(
                  "SignUp",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 8, 15, 157),
                    fontSize: 100,
                  ),
                ),
                SizedBox(height: 20),
                AuthCustom(
                  Picon: Icons.account_circle,
                  title: "Name",
                  controler: name,
                ),
                SizedBox(height: 6),
                AuthCustom(
                  Picon: Icons.phone,
                  title: "Phone",
                  controler: phone,
                ),
                SizedBox(height: 6),
                AuthCustom(
                  Picon: Icons.email,
                  title: "Email",
                  controler: email,
                ),
                SizedBox(height: 6),
                AuthCustom(
                  Picon: Icons.lock,
                  title: "Password",
                  controler: password,
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () async {
                    if (forkey.currentState!.validate()) {
                      final succes = await object.SignUp(
                        name: name.text,
                        email: email.text,
                        phone: phone.text,
                        password: password.text,
                      );
                      // if (phone.text != password.text) {
                      //   ScaffoldMessenger.of(context).showSnackBar(
                      //     SnackBar(
                      //       content: Center(child: Text("Not match")),
                      //       backgroundColor: Colors.red,
                      //     ),
                      //   );
                      //   return;
                      // }
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Center(
                            child: Text("${object.authModel?.massege ?? ""}"),
                          ),
                          backgroundColor: succes
                              ? Colors.greenAccent
                              : Colors.red,
                        ),
                      );
                      if (succes == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Login()),
                        );
                      }
                    }
                  },
                  child: Text("SignUp"),
                ),
                Center(
                  child: Row(
                    crossAxisAlignment: .center,
                    mainAxisAlignment: .center,
                    children: [
                      Text("Aleardy Have Account ?"),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Login()),
                          );
                        },
                        child: Text(
                          "Login",
                          style: TextStyle(
                            color: const Color.fromARGB(255, 8, 15, 157),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
