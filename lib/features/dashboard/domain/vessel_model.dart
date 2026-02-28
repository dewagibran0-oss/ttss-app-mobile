import 'package:flutter/material.dart';

class Vessel {
  final String name;
  final String status;
  final String location;
  final Color statusColor;
  final Map<String, dynamic> specs; // Tambahan untuk detail spek
  final String image;

  Vessel({
    required this.name,
    required this.status,
    required this.location,
    required this.statusColor,
    required this.specs,
    required this.image,
  });
}
