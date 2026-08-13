import 'package:flutter/material.dart';
import 'package:two/Home_Screen.dart';
import 'package:two/Splashscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      home:SplashScreen() ,
    );
  }


}
