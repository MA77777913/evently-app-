import 'package:flutter/material.dart';

class Planet {
  String name;
  String about;
  String distance;
  String length;
  String orbital;
  String radius;
  String mass;
  String gravity;
  String surface;
  AssetImage image;
  String models;
  Planet({
    required this.models,
    required this.length,
    required this.gravity,
    required this.mass,
    required this.orbital,
    required this.radius,
    required this.surface,
    required this.distance,
    required this.about,
    required this.name,
    required this.image,
  });
}
