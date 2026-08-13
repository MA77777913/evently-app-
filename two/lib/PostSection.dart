import 'package:flutter/material.dart';

class PostSection extends StatelessWidget {
  const PostSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(15),
          child: Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage("assets/images/model1.jpg"),
              ),

              SizedBox(width: 15),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Sadie Adler",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  Text("8h", style: TextStyle(color: Colors.grey)),
                ],
              ),

              Spacer(),

              Icon(Icons.more_horiz),
            ],
          ),
        ),

        Image.asset(
          "assets/images/model1.jpg",
          width: double.infinity,
          fit: BoxFit.cover,
        ),

        SizedBox(height: 10),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.thumb_up, color: Colors.blue),
                  SizedBox(width: 5,),
                  Text("120"),
                ],
              ),


              Text("40 Comments", style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),

        Divider(),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TextButton.icon(
              onPressed: () {},
              icon: Icon(Icons.thumb_up_alt_outlined),
              label: Text("Like"),
            ),

            TextButton.icon(
              onPressed: () {},
              icon: Icon(Icons.chat_bubble_outline),
              label: Text("Comment"),
            ),

            TextButton.icon(
              onPressed: () {},
              icon: Icon(Icons.share_outlined),
              label: Text("Share"),
            ),
          ],
        ),

        Divider(),
      ],
    );
  }
}
