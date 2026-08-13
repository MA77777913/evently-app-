import 'package:evently/core/tabs/profile_tab/profile_image_title.dart';
import 'package:evently/core/tabs/profile_tab/switch_language.dart';
import 'package:evently/core/tabs/profile_tab/switch_theme.dart';
import 'package:evently/provider/them_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../utlis/app_color.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Column(
        crossAxisAlignment: .start,
        children: [
           ProfileHeader(),
          SizedBox(height: 20,),
          SwitchThemee(),
          SizedBox(height: 20,),
          SwitchLanguage()

        ],
      ),
    );
  }
}

