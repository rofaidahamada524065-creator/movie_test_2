import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:movie_test_2/Provider/auth_Provider.dart';
import 'package:movie_test_2/Provider/movie_crad_provider.dart';
import 'package:movie_test_2/Provider/movie_provider_getall.dart';
import 'package:movie_test_2/Screens/signup.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => MovieProviderGetall()),
        ChangeNotifierProvider(create: (context) => MovieCradProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: Signup(),
      ),
    );
  }
}
