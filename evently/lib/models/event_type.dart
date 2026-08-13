import 'package:evently/utlis/app_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class EventType {

  final String name;
  final FaIconData icon;
  final String imagePathDark;
  final String imagePathLight;

  EventType({
    required this.name,
    required this.icon,
    required this.imagePathDark,
    required this.imagePathLight,
  });

  static List<EventType> getEventType() {
    return [
      EventType(
        name: "All",
          icon: FontAwesomeIcons.compass,
          imagePathDark: "",
          imagePathLight: "",
      ) ,
      EventType(
          name: "Sports",
          icon: FontAwesomeIcons.bicycle,
          imagePathDark: AppAssets.sportsDark,
          imagePathLight: AppAssets.sports
      ) ,
      EventType(
          name: "Birthday",
          icon: FontAwesomeIcons.cakeCandles,
          imagePathDark: AppAssets.birthdayDark,
          imagePathLight: AppAssets.birthday
      ) ,
      EventType(
          name: "Meeting",
          icon: FontAwesomeIcons.handshake,
          imagePathDark: AppAssets.meetingDark,
          imagePathLight: AppAssets.meeting
      ),
      EventType(
          name: "Book Club",
          icon: FontAwesomeIcons.cakeCandles,
          imagePathDark: AppAssets.bookClubDark,
          imagePathLight: AppAssets.bookClub
      ),
      EventType(
          name: "Exhibition",
          icon: FontAwesomeIcons.cakeCandles,
          imagePathDark: AppAssets.exhibitionDark,
          imagePathLight: AppAssets.exhibition
      )
    ];
  }

}