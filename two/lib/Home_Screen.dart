import 'package:flutter/material.dart';
import 'package:two/CreatePostSection.dart';
import 'package:two/HeaderSection.dart';
import 'package:two/StoriesSection.dart';
import 'package:two/TabsSection.dart';

import 'PostSection.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              HeaderSection(),
              TabsSection(),
              CreatePostSection(),
              StoriesSection(),
              PostSection(),
            ],
          ),
        ),
      ),
    );
  }
}


