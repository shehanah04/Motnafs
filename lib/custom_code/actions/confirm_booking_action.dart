// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';

Future<String> confirmBookingAction(
  DocumentReference sessionRef,
  DocumentReference hobbyistRef,
  String? redeemStatus,
  double? redeemedRiyals,
  String paymentMethod, // "Credit Card" or "Apple Pay"
  double paymentAmount, // The total price from the UI
) async {
  final firestore = FirebaseFirestore.instance;

  try {
    // 1. CHECK FOR DUPLICATES
    final existingBookings = await firestore
        .collection('Booking')
        .where('Session', isEqualTo: sessionRef)
        .where('Hobbyist', isEqualTo: hobbyistRef)
        .get();

    if (existingBookings.docs.isNotEmpty) {
      return 'already_booked';
    }

    // Initialize points to 0 by default
    int pointsValue = 0;

    // 2. DEDUCT POINTS (If redeemed)
    if (redeemStatus != null &&
        (redeemStatus == 'success' || redeemStatus == 'Success') &&
        redeemedRiyals != null &&
        redeemedRiyals > 0) {
      pointsValue = (redeemedRiyals * 100).toInt();

      await hobbyistRef.update({'Points': FieldValue.increment(-pointsValue)});
    }

    // 3. CREATE THE BOOKING
    DocumentReference newBookingRef =
        await firestore.collection('Booking').add({
      'DateTime': DateTime.now(),
      'Hobbyist': hobbyistRef,
      'Session': sessionRef,
      'Status': 'Active',
      'CompletedAt': null,
    });

    // 4. ADD TO ATTENDEES LIST
    await sessionRef.update({
      'attendees': FieldValue.arrayUnion([hobbyistRef])
    });

    // 5. CREATE PAYMENT RECORD
    // Points will be 0 if the 'if' condition in Step 2 was not met
    await firestore.collection('Payment').add({
      'Status': 'Successful',
      'Amount': paymentAmount,
      'Method': paymentMethod, // Strictly "Credit Card" or "Apple Pay"
      'Booking': newBookingRef,
      'Points': pointsValue, // Always added: either 0 or the redeemed amount
    });

    return 'success';
  } catch (e) {
    return 'error: $e';
  }
}
