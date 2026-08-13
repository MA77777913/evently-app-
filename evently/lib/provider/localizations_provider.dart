import 'package:flutter/material.dart';

class LocalizationsProvider extends ChangeNotifier {
  String currentLang = "en";

  void changeLang(String lang) {
    currentLang = lang;
    notifyListeners();
  }

  void toggleLanguage() {
    currentLang = currentLang == "en" ? "ar" : "en";
    notifyListeners();
  }
}