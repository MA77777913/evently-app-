import 'package:flutter/material.dart';

class CalcButton extends StatelessWidget {
  Color textColor;
  Color backColor;
  String? label;
  IconData? icon;
  bool isDigit;
  void Function() onPressed;
  CalcButton({
    super.key,
    this.backColor = Colors.grey,
    this.label,
    this.textColor = Colors.blue,
    this.icon,
    this.isDigit = true,
    required this.onPressed,
  }) : assert((label != null) != (icon != null),"give me label or icon");

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        onPressed();
      },
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),

        ),
        fixedSize: Size(80, 80),
        backgroundColor: backColor,
      ),
      child: label != null
          ? Text(label!, style: TextStyle(color: textColor, fontSize: isDigit ? 33 : 26))
          : Icon(icon,size: 26,color: Colors.white,),
    );
  }
}
