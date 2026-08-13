

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mm/uitles/app_colors.dart';

class ContactCard extends StatelessWidget {
  final String name;
  final String email;
  final String phone;
  final VoidCallback onDelete;
  final File? image;


  ContactCard({
    super.key,
    required this.image,
    required this.onDelete,
    required this.phone,
    required this.name,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              SizedBox(
                height: 180,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(15),
                    topLeft: Radius.circular(15),
                  ),
                  child: image != null
                      ? Image.file(
                    image!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 180,
                  )
                      : Image.asset(
                    "assets/image/image.jpg",
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 180,
                  ),
                ),
              ),
              Positioned(
                bottom: 10,
                left: 5,
                child: Container(
                  padding: EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: AppColors.beige,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    name,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: AppColors.darkBlue,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              spacing: 10,
              children: [
                Row(
                  children: [
                    Icon(Icons.email),
                    SizedBox(width: 5),
                    Expanded(child: Text(email)),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.phone),
                    SizedBox(width: 5),
                    Expanded(child: Text(phone)),
                  ],
                ),
              ],
            ),
          ),

          Spacer(),
          SizedBox(
            width: 180,
            child: ElevatedButton.icon(
              onPressed: onDelete,
              icon: Icon(Icons.delete, size: 18),
              label: Text("Delete"),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}
