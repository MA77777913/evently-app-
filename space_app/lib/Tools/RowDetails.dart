import 'package:flutter/material.dart';
import 'package:space_app/Planets/Planets.dart';

class RowDetails extends StatelessWidget {
  final String title;
  final String detail;

  RowDetails({super.key, required this.title, required this.detail});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 5,
      children: [
        Text(
           "$title :",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 8),

        Text(
          detail,
          style: TextStyle(color: Colors.white70, fontSize: 18),
        ),
      ],
    );
  }
}
