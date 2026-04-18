import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

bool isAdult18(DateTime? birthDate) {
  if (birthDate == null) return false;

  final now = DateTime.now();
  int age = now.year - birthDate.year;

  // if birthday hasn't happened yet this year, subtract 1
  final hasHadBirthdayThisYear = (now.month > birthDate.month) ||
      (now.month == birthDate.month && now.day >= birthDate.day);

  if (!hasHadBirthdayThisYear) age--;

  return age >= 18;
}

DateTime startOfMonth(DateTime date) {
  return DateTime(date.year, date.month, 1);
}

DateTime startOfNextMonth(DateTime date) {
  return (date.month == 12)
      ? DateTime(date.year + 1, 1, 1)
      : DateTime(date.year, date.month + 1, 1);
}

double? calculateProgress(
  int? count,
  int? goal,
) {
  final c = (count ?? 0).toDouble();
  final g = (goal ?? 4).toDouble();
  if (g == 0) return 0;
  final v = c / g;
  return v.clamp(0.0, 1.0);
}

double? pointsToRiyal(int? points) {
  return ((points ?? 0) / 100).toDouble();
}

String monthKey(DateTime date) {
  final y = date.year.toString();
  final m = date.month.toString().padLeft(2, '0');
  return '$y-$m';
}

bool? canRedeem(
  String? inputString,
  double? userBalance,
) {
  // 1. Safety check: Is the text empty?
  if (inputString == null || inputString.isEmpty) {
    return false;
  }

  // 2. Convert text to Double (to match your balance type)
  double enteredAmount = double.tryParse(inputString) ?? 0.0;

  // 3. Handle null user balance safely
  double actualBalance = userBalance ?? 0.0;

  // 4. THE RULES:
  // Must be positive AND Must be less than or equal to balance
  if (enteredAmount > 0 && enteredAmount <= actualBalance) {
    return true;
  } else {
    return false;
  }
}

List<WorkshopRecord>? searchWorkshop(
  List<WorkshopRecord>? workshopList,
  String? searchText,
) {
  // 1. Safety Check: If the list from Firebase hasn't loaded or is null, return empty
  if (workshopList == null || workshopList.isEmpty) {
    return [];
  }

  // 2. If search bar is empty, return an empty list
  if (searchText == null || searchText.trim().isEmpty) {
    return [];
  }

  // 3. Secret Sauce: A mini-function to normalize Arabic text
  // (Updated to accept String? so it never crashes if a name is missing)
  String normalizeArabic(String? input) {
    if (input == null) return ''; // Fallback for empty names
    return input
        .replaceAll(RegExp(r'[أإآ]'), 'ا') // Unifies Alef
        .replaceAll('ة', 'ه') // Unifies Taa Marbuta and Haa
        .replaceAll('ى', 'ي') // Unifies Yaa and Alef Maksura
        .replaceAll(
            RegExp(r'[\u064B-\u065F]'), ''); // Removes Harakat (Tashkeel)
  }

  // 4. Normalize what the user typed
  final search = normalizeArabic(searchText.trim());

  // 5. Filter the list
  return workshopList.where((w) {
    // Safely get the workshop name and normalize it
    final workshopName = normalizeArabic(w.name);

    // Now perform the perfect 'contains' match!
    return workshopName.contains(search);
  }).toList();
}

int? durationInMIN(
  String? startTime,
  String? endTime,
) {
  if (startTime == null || endTime == null) return 0;
  final startParts = startTime.split(':');
  final endParts = endTime.split(':');

  final startMinutes = int.parse(startParts[0]) * 60 + int.parse(startParts[1]);
  final endMinutes = int.parse(endParts[0]) * 60 + int.parse(endParts[1]);

  if (endMinutes < startMinutes) {
    return (1440 - startMinutes) + endMinutes;
  }

  return endMinutes - startMinutes;
}

int? calculatePoints(int? durationInMinuts) {
  if (durationInMinuts == null) return 0;

  return (durationInMinuts / 60).floor() * 100;
}

DateTime? calculateEndTime(
  DateTime startTime,
  double durationMinutes,
) {
  // Convert the double to an int before passing it to the Duration
  return startTime.add(Duration(minutes: durationMinutes.toInt()));
}
