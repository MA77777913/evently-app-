import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CreatePostSection extends StatelessWidget {
  const CreatePostSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage("assets/images/model1.jpg"),
          ),
          SizedBox(width: 15),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "What's in Your Mind?",
                hintStyle: TextStyle(color: Colors.grey, fontSize: 20),
                border: InputBorder.none,
              ),
            ),
          ),
          Spacer(),

          Icon(Icons.photo_library, color: Colors.green, size: 35),
          Divider(thickness: 5, color: Colors.black),
        ],
      ),
    );
  }
}
