import 'package:cloud_firestore/cloud_firestore.dart';

class EvenModel {
  String? id;
  String title;
  String description;
  String imagePath;
  DateTime dateTime;
  String eventType;
  bool isFavourite;

  EvenModel({
    this.id,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.eventType,
    required this.imagePath,
    this.isFavourite = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'imagePath': imagePath,
      'dateTime': Timestamp.fromDate(dateTime),
      'eventType': eventType,
      'isFavourite': isFavourite,
    };
  }

  factory EvenModel.fromJson(
      Map<String, dynamic> json,
      String id,
      ) {
    return EvenModel(
      id: id,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imagePath: json['imagePath'] ?? '',
      dateTime: json['dateTime'] != null
          ? (json['dateTime'] as Timestamp).toDate()
          : DateTime.now(),
      eventType: json['eventType'] ?? '',
      isFavourite: json['isFavourite'] ?? false,
    );
  }
}