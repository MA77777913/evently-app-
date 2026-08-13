import 'package:flutter/material.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Facebook",
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1877F2),
            ),
          ),
          Row(
            children: [
              CircleAvatar(
                child: Icon(
                  Icons.add,
                  color: Colors.black,
                  size: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 10),
              Icon(Icons.search, size: 25),
              SizedBox(width: 10),
              Icon(Icons.message, size: 25),
            ],
          ),
        ],
      ),
    );
  }
}
