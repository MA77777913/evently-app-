import 'package:flutter/material.dart';
import 'package:space_app/space_flis/ScreenOne.dart';
import 'package:space_app/space_flis/ZeroScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
   return MaterialApp(
     debugShowCheckedModeBanner: false,
     initialRoute: ZeroScreen.routoName,
     routes: {
       ZeroScreen.routoName:(context) => ZeroScreen(),
       ScreenOne.routeName: (context) => ScreenOne()
     },
   );
  }

}
