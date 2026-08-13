import 'package:flutter/material.dart';
import 'package:mm/uitles/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final Function(String)? onChanged;
   CustomTextField({
    super.key,
     required this.onChanged,
    required this.hintText,
    this.controller,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (value){
        onChanged?.call(value);
      },
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(
        color: AppColors.beige,
      ),
      decoration: InputDecoration(
        hintText: hintText,

        hintStyle: const TextStyle(
          color: Colors.white70,
          fontSize: 20
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: AppColors.beige,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: AppColors.beige,
            width: 2,
          ),
        ),
      ),
    );
  }
}