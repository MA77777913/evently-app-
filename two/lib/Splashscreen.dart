import 'dart:async';
import 'package:two/LoginScreen.dart';

import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

             Spacer(),

            Icon(
              Icons.facebook,
              size: 90,
              color: Colors.blue,
            ),

             Spacer(),

             Text(
              "From",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 24,
              ),
            ),

             SizedBox(height: 10),


            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                 Text(
                  "∞",
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                 SizedBox(width: 5),

                 Text(
                  "Meta",
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 35,
                  ),
                ),
              ],
            ),

             SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
