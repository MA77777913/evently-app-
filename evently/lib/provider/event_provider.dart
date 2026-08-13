// lib/core/tabs/home_tap/home_provider.dart
import 'package:flutter/material.dart';
import '../../../models/event_type.dart';
import '../../../models/even_model.dart';
import '../../../utlis/app_assets.dart';

class HomeProvider extends ChangeNotifier {
  final List<EventType> categories = EventType.getEventType();

  final List<EvenModel> _allEvents = [
    // EvenModel(
    //   title: "This is a Birthday Party ",
    //   dateTime: DateTime(2023, 3, 8),
    //   eventType: "sports",
    //   imagePath: AppAssets.sports,
    //   isFavourite: true,
    // ),
  ];

  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  EventType get selectedCategory => categories[_selectedIndex];

  void changeCategory(int index) {
    if (_selectedIndex == index) return;
    _selectedIndex = index;
    notifyListeners();
  }

  String getSelectedImage(bool isDark) {
    final category = selectedCategory;
    return isDark ? category.imagePathDark : category.imagePathLight;
  }

  List<EvenModel> get filteredEvents {
    if (selectedCategory.name == "All") return _allEvents;
    return _allEvents
        .where((e) =>
    e.eventType.toLowerCase() == selectedCategory.name.toLowerCase())
        .toList();
  }

  void toggleFavourite(EvenModel event) {
    event.isFavourite = !event.isFavourite;
    notifyListeners();
  }
}