import 'dart:math';

import 'package:flutter/material.dart';

import 'Input.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        image: DecorationImage(
          image: AssetImage("assets/image/iPhone 16 - 1.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.green,
          leading: Icon(Icons.arrow_back_ios, color: Colors.white),
          title: Row(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage("assets/image/iPhone 16 - 1.png"),
              ),
            ],
          ),

        ),
        body: Column(
          children: [
          Expanded(

            child: Container(
              color: Colors.brown,
              child: Input(),
            ),
          )
          ],
        ),
      ),
    );
  }
}
