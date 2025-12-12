import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'Student Management System';
  static const String firestoreClasses = 'classes';
  static const String firestoreStudents = 'students';

  // Colors
  static const Color primaryColor = Color(0xFF6A1B9A);
  static const Color secondaryColor = Color(0xFF8E24AA);
  static const Color accentColor = Color(0xFFAB47BC);
  static const Color backgroundColor = Color(0xFFF5F5F5);

  // Text Styles
  static const TextStyle appBarTextStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static const TextStyle titleTextStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
  );

  static const TextStyle subtitleTextStyle = TextStyle(
    fontSize: 14,
    color: Colors.grey,
  );

  // Padding
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 12.0;

  // Assets
  static const String logoPath = 'assets/logo.png';
}

class FirestorePaths {
  static const String classes = 'classes';
  static const String students = 'students';

  static String classDoc(String id) => 'classes/$id';
  static String studentDoc(String id) => 'students/$id';

  static String classStudents(String classId) => 'classes/$classId/students';
}