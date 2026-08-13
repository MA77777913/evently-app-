import 'package:flutter/material.dart';
import 'package:mm/screens/home_screen.dart';
import 'package:mm/uitles/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'contact App',
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home:(_)=> HomeScreen(),
      },
    );
  }
}
