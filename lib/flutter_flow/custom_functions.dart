import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/auth/firebase_auth/auth_util.dart';

String? calculateAgeAndNavigate() {
  Future<void> calculateAgeAndNavigate(
      DateTime birthDate, BuildContext context) async {
    final now = DateTime.now();
    int age = now.year - birthDate.year;

    // Adjust if birthday hasn't happened this year
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }

    if (age >= 18) {
      Navigator.pushReplacementNamed(
          context, '/faceVerifypage'); // or your route name for FaceVerifypage
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Sorry, you must be 18 or older to use this app."),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 4),
        ),
      );
    }
  }
}
