import 'package:flutter/material.dart';

class ProviderTheme extends ChangeNotifier {

   bool isDark = false;
   onChangeTheme(bool value){
      isDark = value;
      notifyListeners();
   }
   ThemeMode get themeMode {
    return isDark ? ThemeMode.light : ThemeMode.dark;
  }
}