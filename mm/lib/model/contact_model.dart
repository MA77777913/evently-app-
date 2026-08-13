import 'dart:io';

class ContactModel {
  String name;
  String email;
  String phone;
  final File? image;

  ContactModel({
    required this.image,
    required this.name,
    required this.email,
    required this.phone,
  });
}
