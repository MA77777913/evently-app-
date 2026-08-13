import 'package:flutter/cupertino.dart';

class LangProvider extends ChangeNotifier {

  String currentLang = "en";

  chengeLang(){
    currentLang = currentLang == "en" ? "en" : "ar";
    notifyListeners();
  }

}