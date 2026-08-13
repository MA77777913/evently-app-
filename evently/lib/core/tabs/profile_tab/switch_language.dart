import 'package:evently/provider/localizations_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SwitchLanguage extends StatelessWidget {
  const SwitchLanguage({super.key});

  @override
  Widget build(BuildContext context) {
    final lacl = context.watch<LocalizationsProvider>();
    return  Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 2,
        ),
        decoration: BoxDecoration(
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("language"),
            Switch(
              value:lacl.currentLang == "ar" ,
              onChanged: (v){
                  lacl.changeLang(v ? "ar" : "en");
              },
            )

          ],
        ),
      ),
    );;
  }
}
