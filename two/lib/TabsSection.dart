import 'package:flutter/material.dart';

class TabsSection extends StatelessWidget {
  const TabsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      // spacing: 10,
      children: [
        Icon(Icons.home, color: Colors.blue, size: 35),
        Icon(Icons.ondemand_video_outlined, size: 35),
        Icon(Icons.storefront_outlined, size: 35),
        Icon(Icons.person_outline, size: 35),
        Icon(Icons.notifications_none, size: 35),
        CircleAvatar(child: Icon(Icons.person)),
      ],
    );
  }
}
